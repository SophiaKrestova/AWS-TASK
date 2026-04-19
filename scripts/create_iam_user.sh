#!/bin/bash

USER_NAME="admin-user"
GROUP_NAME="AutomationGroup"

aws iam create-group --group-name $GROUP_NAME
aws iam attach-group-policy \
    --group-name $GROUP_NAME \
    --policy-arn arn:aws:iam::aws:policy/AdministratorAccess

aws iam create-user --user-name $USER_NAME
aws iam add-user-to-group --user-name $USER_NAME --group-name $GROUP_NAME

aws iam create-access-key --user-name $USER_NAME > automation_credentials.json

