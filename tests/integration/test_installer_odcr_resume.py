"""Exercise the real placement writer and reader with a mock AWS CLI."""
import os
from pathlib import Path
import subprocess

import pytest
import yaml


ROOT = Path(__file__).resolve().parents[2]


@pytest.mark.parametrize('group', ['control_plane', 'control_planes', 'control_planes1'])
def test_odcr_resume(tmp_path, group):
    aws = tmp_path / 'aws'
    aws.write_text('#!/bin/sh\necho \'["z1","z2","z3","z4"]\'\n')
    aws.chmod(0o755)
    infra = ROOT / 'ansible/cloud_providers/aws/infrastructure_deployment.yml'
    writer = next(t for t in yaml.safe_load(infra.read_text())[0]['tasks']
                  if t['name'] == 'Persist reserved AZs for the opt-in OpenShift network cap')
    reader = ROOT / 'ansible/roles/host_ocp4_installer/tasks/limit_aws_network_zones.yml'
    common = dict(output_dir=str(tmp_path), aws_region='mock', aws_access_key_id='mock',
                  aws_secret_access_key='mock', host_ocp4_installer_aws_max_network_zones=3)
    env = dict(os.environ, PATH=f"{tmp_path}:{os.environ['PATH']}",
               ANSIBLE_COLLECTIONS_PATH=str(ROOT / 'ansible/collections'))

    def run(tasks, **extra):
        play = dict(hosts='localhost', connection='local', gather_facts=False,
                    vars=dict(common, **extra), tasks=tasks)
        path = tmp_path / 'play.yml'
        path.write_text(yaml.safe_dump([play]))
        subprocess.run(['ansible-playbook', '-i', 'localhost,', '-e',
                        'aws_access_key_id=mock aws_secret_access_key=mock', str(path)],
                       cwd=ROOT, env=env, check=True)

    run([writer], r_agnosticd_aws_capacity_reservation={'reservations': {
        group: {'availability_zone': 'z4'}, 'workers1': {'availability_zone': 'z2'}}})
    # Separate controller invocation: no registered ODCR result in memory.
    run([writer, {'include_tasks': str(reader)}, {'assert': {'that': [
        "_host_ocp4_installer_control_plane_zones == ['z4']",
        "_host_ocp4_installer_compute_zones == ['z2']"]}}])
