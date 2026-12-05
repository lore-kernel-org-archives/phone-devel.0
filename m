Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480366;
	b=GAEtfw5nZ9lYjm0Hpq2J60UARQzElit2McAMk3dCcWV6z+zc9+BdBf1q8TNbrtD0n/Eq
	 eE2kjgl8ZeG6x77PcD2ljNM2xwZUMmwQVigzqoZbomBcWHC/aQcTWykbILfbfsbrnWX16
	 ZvSWJZh349p9eSa5mT4sgTHd/vzwXG3Ys6rpTHFv+qHy8zSOuV8jtU9iP+UEc//G9aWM0
	 cWU/52XBhGtC/YPW9rM+6ORhiK6nadplDtFCWO+6QPHZ669B+X8U1BMOAgN2tlN0D21bS
	 x1MGweDPGdnlEKyiQv3PfdIO4pPxQmsV2J3JwlYjiknGKEePwKzSUoH//OBnLXAQPIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=htVV4c3f4El249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=;
	b=LZ6kK4WJeT9LEv+ICvkP0YAIPUk+8dpxboDsM792T3A61HnDVx3EuaoLAhUR/3ekuM+1
	 /DqV8TpyUDGxQmRVSRnoEIlRf6X6Wn0rUWDfaX+erV9qaExCl5HQboAEnMNWIXynPp5+R
	 bM0v9IDqRDLSnq8KH7mYFXf5a04x7ptCdPRjTQ5E+lzMp1x7f9C6QK5BMDYnANmPYH5zB
	 hQImKgxNLYyjCpmaANc2TIdu7LafWKLzHl2zxQn/RvmkXUx4ZzTc5CwrzSwLhBKDUkBIK
	 GMYE4H18szK3S/H2+BPoGehyCz+CRygKc21JWT3jiT1o8XIhQ6OQWJ9xMQd0V7noS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA9O5w0K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bt2tqFws;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE3D606A330
	for <phone-devel@vger.kernel.org>; Sat,  5 Dec 2026 14:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE3D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA9O5w0K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bt2tqFws
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5D650M4082670
	for <phone-devel@vger.kernel.org>; Sat, 5 Dec 2026 14:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=htVV4c3f4El
	249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=; b=FA9O5w0KALv5+Taoh10wCKA1osW
	XctsWGfwVRiDhpgyRB6QZI/qvkgAUlD9Dv3W5nu5Gw+LMPx/dPIXsDi+6N6HLIdb
	16t3PYpCFlOeGReDH8hH/RC4wY7u3Mwl43wIaK0JQv2KopJkOGa5UKzEKBqUnbH9
	7f17bOuR1J43AbxAJyWBMBpzaKC+8Pf6rGck5sZXuqHtcFOuJGBzMO9Ijhx0bI2j
	uSmbTzykGEE2UM7cRTwXMXrL3j3TqpBNpEqPvYeW/kkwrBF8ICtCrPHrQoZpKFW6
	VjMayoDwPN67M+BRzoW/VaZYO5L/z3pLm7UQc/x+jAclgo4MkThrIGQuxOQ==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvs3wm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Sat, 05 Dec 2026 14:19:24 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67c58f18a42so3234006d50.3
        for <phone-devel@vger.kernel.org>; Sat, 05 Dec 2026 06:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796480364; x=1797085164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htVV4c3f4El249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=;
        b=Bt2tqFwsBajdjxT6w7/2uUGtO2XNzwnzTIXF5jPx9XCZZslYMachxX7FlQ3OCuCfz8
         sI0tSKEtKVw+SEt4sS04p4tYSO1oVRg3zqjV1Yrka+tbsLpt/vvOJJHDfTzmx3s1KX7a
         jxFsmKW6en0rCQDt1uD8APpgROj3MTgPJ0iwpu1Tw2wKxTsXikIeZX1Vr7iHkgJVIfoP
         HooKITKpHdVbndPkIrfeVXxzBk5toBoIZI54GZFSKLF1Gt9SiDym8YOtjnGxWAPtm19Q
         MXcbbr/ynqX7PrfnY6hODfj+bR4x2Fge208lnRnij6UwS2H+ynFTNkOo9PIDhSgXYBmC
         re3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480364; x=1797085164;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=htVV4c3f4El249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=;
        b=q0AqdKeWQl2nMcV5cM0Bpq3UTRbWIKEW+i6Pis7tJfwatlv13A82+NUkJRXJ4O8Nuc
         CDOQ8+SyS5pUaIN6ZOAVWEwm7TL4xuX9blahWnRzXFScJZPF/hUIg0M24/iqgwnxuTAq
         C423yZXSagyqCG7HmLiWkFPROf85III0YevNGoy8gI76FMH1abb9hvK1u7VmaUt+VbJ2
         7KXPGBBDn8LUvGi7t2eDpECMBzZWOwq6C6wY8huH0DpyV5FHTnN/92ZL2hOdRj9grXiA
         /t+vGoep1RTObS4wwe9Z0uQQvZYoPGEQTeVEf6v/xaRG43d7foYVJ0HCtNlOE8dQf68b
         bpJg==
X-Forwarded-Encrypted: i=1; AL+hErHhuQsnHy67NlROTgGoP0grQgBFEJop5WnQkaYjA8BPMA6GuF15b5UXk50ISgFyBJW3MIFNAzEGkGOzCw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF+vCTj/e2nNjSMFqM4ZLVNJyuz5g+nyWaM/m5nF7ZTwaH0Tc7G
	Ip+NYHmcSNJNLHkEbm0mOk3sxYqkzOt1UP748ikMZnK5EN8lTnyDkP0SCeTNd9j8M5I7oaMfoQF
	C/OYXcDUwfCvuy33tAxMG/EbIl19aOeJGKvhRHITpYpnzgoFWZTUp0P9aqNJhNTYqzoSC/LQzjA
	==
X-Gm-Gg: AZFdTZdTwDyTRW2MQlLA78zpjGel2V2QjqWxVNZD/2WdRGSGUeUek47sFIqQsiOGSuJ
	cAFmJwCHQU1tUd85xkp4GaA/DYZk6U7KInF4IsUNhvSrOr0ndIgZwpdv7Vkhmaj3RgibH/JGfnS
	niz2Izt4o4Zwj14aQC7kMbsElDQEZMy3LELbYEDX4+ynPWkKe6XEmwKN8fYvQEIF1Jgggw3M+ly
	wN+ORuNMmfUEZuddMzdvcVBQGg7Jmj+CHwtIdagRdVCn3z+9KMa/G6z/4gMI/Ja79Xz5AeRVCpa
	8+kEMIIzpTRT9a1L8TjcL4fTj5fZnXE0XVNHKiJ8H/dnWLAk+qx9w9eHbdmerSwgl1zzzFciX2o
	q60LC6l8iuCOxmToEUFsNF4HrZcMUzYBY0xI3kNvqpWUjpW0om9t99bHlM7FYJIjqX6OhSlSdXG
	HeDrnYftvam+IwthP+ynVglxXu4YtGkSIHOg==
X-Received: by 2002:a05:690e:439a:b0:67e:63cf:63d5 with SMTP id 956f58d0204a3-67f7248645emr1198970d50.94.1796480363911;
        Sat, 05 Dec 2026 06:19:23 -0800 (PST)
X-Received: by 2002:a05:690e:439a:b0:67e:63cf:63d5 with SMTP id 956f58d0204a3-67f7248645emr1198966d50.94.1796480363504;
        Sat, 05 Dec 2026 06:19:23 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2afc5sm2278121d50.19.2026.12.05.06.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:19:22 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Hans Verkuil <hverkuil@kernel.org>, Dan Carpenter <error27@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] media: venus: core: look up static codec nodes among children only
Date: Sat,  5 Dec 2026 09:19:20 -0500
Message-ID: <20261205141920.2626417-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
References: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: gXwGfDPZMFtoepdOhsGhMACDWJoLxR7n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA1NiBTYWx0ZWRfX4htFOPzWFeBS
 X+2RVww0gD6ceizDJLCgqI1D31PbxLpDaGFijyGGd0eqBXwz9i98Pk6q+E+1nhPdKthP6Onc6xI
 2JoNOPgAZSuBiVP5Ut9ydOql39Uj3D6jFp4KMO4sRT+MYcqPjH8V55vQuwmcqCvgIEMnv11ImtS
 fokrbR54fXcf+cOc9Ty91ZJomnq6fxzpFyuRIAYVa+2gdZEOSA2uc4SoeKL0jYigBX5F1OpxNp9
 D3iC6Ds4gsit4OPiqNwTyUmIxHu1kEeKbLZnSE0hZ+JQ9nvcA4Go53cW6GNphAkFoK/0OkurQ5B
 wmmA27MmEFtOf1kqwti+eHNh2PzjmsCgmTFy+DrQHGYzoRK7CJAxIU73qPXA/XYVUU/WJOrOZKh
 3i1mPINysQAjwIU2iBF3z330Lb398FdkMPLnKp7r0VkXOC7mJAhztGRSg8XUOeqZ00lsYOmKez4
 O+Tr00IHjAY2zzWGFnw==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b141d6c cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=EPkoLpHGQP8tqR419VkA:9 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-ORIG-GUID: gXwGfDPZMFtoepdOhsGhMACDWJoLxR7n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA1NiBTYWx0ZWRfX2DetraH0nXj4
 MQp3hgieKY66ovu8wU8SxTBxBe9/9hWikygRQMi6f/YbH3RDIxJkmClONvAiDvK8EIWU2WeqMLE
 um3YZlo3/2f+DXDhLdXkZFRZpzMoJ3M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050056

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # qcs615-ride
