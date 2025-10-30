*** Settings ***
Library     FlaUILibrary
Library     SikuliLibrary
Library     DebugLibrary
Library     Collections
Library     String

# Pages
Resource    ${CURDIR}/../keywords/common.resource
Resource    ${CURDIR}/../keywords/common_sikuli.resource
Resource    ${CURDIR}/../keywords/page/simple_control_page.resource
Resource    ${CURDIR}/../keywords/page/complex_control_page.resource

# Features

# Setting
Resource    ${CURDIR}/./settings/app_settings.resource

# Locator
Resource    ${CURDIR}/../keywords/locator/simple_control_locator.resource
Resource    ${CURDIR}/../keywords/locator/complex_control_locator.resource

# Test data
Variables   ${CURDIR}/./testdata/simple_control_testdata.yaml

# translation
# Variables   ${CURDIR}/../translation/web/ecommerce.yaml