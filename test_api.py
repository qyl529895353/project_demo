#!/usr/bin/env python3
"""
简单的API测试脚本
"""

import requests
import json

BASE_URL = "http://localhost:8000"

def test_signup():
    """测试用户注册"""
    print("Testing /signup/ endpoint...")
    
    data = {
        "email": "test@test2.com",
        "password": "123"
    }
    
    response = requests.post(f"{BASE_URL}/signup/", json=data)
    print(f"Status Code: {response.status_code}")
    print(f"Response: {response.json()}")
    
    return response.json()

def test_signin():
    """测试用户登录"""
    print("\nTesting /signin/ endpoint...")
    
    data = {
        "email": "test@test2.com",
        "password": "123"
    }
    
    response = requests.post(f"{BASE_URL}/signin/", json=data)
    print(f"Status Code: {response.status_code}")
    print(f"Response: {response.json()}")
    
    return response.json()

def test_me(access_token):
    """测试获取用户信息"""
    print("\nTesting /me/ endpoint...")
    
    headers = {
        "Authorization": f"Bearer {access_token}"
    }
    
    response = requests.get(f"{BASE_URL}/me/", headers=headers)
    print(f"Status Code: {response.status_code}")
    print(f"Response: {response.json()}")
    
    return response.json()

if __name__ == "__main__":
    print("Starting API tests...")
    
    try:
        # 测试注册
        user_data = test_signup()
        
        # 测试登录
        token_data = test_signin()
        access_token = token_data.get('access_token')
        
        if access_token:
            # 测试获取用户信息
            test_me(access_token)
        
        print("\n✅ All tests completed successfully!")
        
    except requests.exceptions.ConnectionError:
        print("\n❌ Cannot connect to server. Make sure the server is running.")
    except Exception as e:
        print(f"\n❌ Error during testing: {e}")
