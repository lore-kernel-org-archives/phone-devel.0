Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000268;
	b=ibJOreSKb5lS7vX+pUm+XxYyMTSMEYXMac5Rj7E7RhkLCb8xYMo6WdEDeHrbdTrO15N3
	 29jtGHvBHBJkbyFJik8C8dfkxnlNRobttw8qi+iCLJ1Wk45G4JOGyx1O4xyoqCp9nxGeZ
	 3ZGztnCDdAWlRDHZEeAnOzKUjTRVvQ+srIEj4IuVl7kYptHUByfK1aTZi3LwQiS0uZorY
	 FPGznT3qSR1BALxpT2viAZ+Zth6b/t0R01ihL7okmQpFnIVw6fHpngtVlJWY5MgY0ZqND
	 fivRPC/OTqT9wbR8IgoROb/i0qygPggsmL5P2qYTrGrJUSjlI+QnlD/UZHndFHzLl1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=;
	b=jJ19UN9jc27RCGzHgKAbJbISNV7oqpC9zwZW0SCJe3CkkZdEvOIPJ6RXgxpfae/l9pAd
	 RUQnos9ENaGp0H7qf6kE/Ps+g/b1dWO0Dxwi+/ppHQb6TK2gnYy1ldTwTu4qRyI8iZMgZ
	 +0Dvz8yCEnhGBdYC6eA7eq9AP/d5S6mO5mOng+CkVTkpUJiAQSMDr58OEmcK+FLqJwK+W
	 XC4NP9mK+ZhYk13HKGl/wKXS4ZEPsyd2+N9KKPdi4douMUMMuare+32hk7fDmafPMKj9S
	 EaGs9lyeLdV8UPwpgFDVI4Qyu6RM98zGXUrz8o2p6/+lGhMYV1ja1igGXpmPN+AGI9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItsH74AV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETacgP3W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B244C606A680
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B244C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItsH74AV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETacgP3W
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pS282956576
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=; b=ItsH74AV1n08K22H
	/emFlfQ912vOmvopGzr9D2kUSRxu4/n/nfE5uu2aWC7N7vtBNnc55uebygLj4J6z
	GG3DXkUWZ5FFtdweiQw4/dpY4q+qX4ZwOdJxZI1DBQrFMCwVEyebY/dwfBsJsMjE
	28035LFiiKl76vx0kQTxtitOZn1lIIfFvNbRJRZ89Y8kqjgze94zAmqpn/YRv00L
	eQliewIaqNtLqevV9pV3aRin9LI7eAbE1CRBJH9utRxrze/Mx897aMOFTk4UY243
	foLnhslBT61LZLhGZ9O83jnTpl3KtDllEgrGz5wu0NXkfg9PUdh6MxTGBmSc7W05
	GUR3Vg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3cn8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:25 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949664eec1fso6740885a.0
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 06:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000265; x=1797605065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=;
        b=ETacgP3W8cxJ1xKn0ZbjkchpUD5vEmYiRqD3N0JibYY3RsQWVillvstQXBKhpueUg9
         c6zr3n/wLPPwSJO2mY/PVmeQxt7GDPh1+cmH/4RZtFF2nulsElFGb0ErEEGfYwEEPqDd
         aaTEPLG6JBOoJ8HKsuubvgNfiALLsrL6byEEZbC/wVVp3rzOgskDVFPXIzvhp3lkAcYe
         GpSxYQRRwX7aDhWFBdBYH07lFStAPBW8R5jf1jksiBEl4uM8uMLiNGKBMbN2ZBZECozo
         bHt/VmoxwMjlycsrONGpTQ/RYDQ42NlhE1+nM616BxC8+tADowbIXUhd6GEC05qnJYsT
         Us6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000265; x=1797605065;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=;
        b=xMp1r5gheFpRqbqZrXxzDVggyV0FvPCtgoPBwacjLUufrXgcTkw79ISlnkoWnJd3wM
         8Qm2FXkGGdOpNaNfFCQhSi3gEIAoySfuNs8yCU8CUpQaIUJmQZpbiWtR5c/8Y/FhCwGd
         P0Pj89TAb1lQ0/VM+YJ4G+B687j/b9OiRwN6/Gqe0sjnwiRfkFzdkwvInN6pFW/tLEbq
         zrQ5eDcrkuCmiQxH0oUgrACog+dvxwCwlTWKqMjnYUADwmGdmqcZOvjGfHMeRvQnSQ15
         Fy9gvQa3FA8u5ZMCYPAU/gFLY98Dv0LyTfgq0Fzrkzindo4MVg+O/rRKgEMtHWlR2qnB
         knmQ==
X-Forwarded-Encrypted: i=1; AL+hErGKHs9PegDj0j3qDncLsgfDFTrwMxlmLARNUi1o9pNuG+PWbJ82b3WVn6vI9rZXPddwdlfEjV2Is/kJfg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8LqQN2eVVARtZf6+SyRYDx8whUV1WnWbDQysjDjordinNNatRb
	vSFz8h771LAyyg4jdnwqOY4RzQawglP55dhzrdyRBQt20n+EqAL26Lb+cflSd0fr6L4txm0pqSg
	A657NeSSM4IvV03LNocQ3O3alBsQX34AtiWKCiBBiSLBZ1PB1izY7NskdqrskBBzRmg==
X-Gm-Gg: AZFdTZffmGjIZlmYVvB583irMAIsZEnsbFIbDloj6l+FXFt/tzOQaDfXaD5V5+xRzoH
	QATjTVkH3O5A/+LfhqHlM7FucSfmfinCM7CGN9fRCcnd4fAAsZ7ajGVNlDTKxjTc430zsxrDWWQ
	1etqq/UBmL20/spxNMx9F0hJSgz17WKfZsXoBkIKiEvZh8SPnnENjLQjsz/dd3v5/vARwuPXmR5
	lrUqtwA4O48sG9pChcHE89pcmTWOzqVWBBLNmyqLx/oRiT5Ft9IlmCdDMWhB9IT/xTVeG6dSFlD
	cTZi5JRkbPor1xBYRMG8XNqDYG1V7L6hqjYVCQGvhgAIpMkfMGtD9S+8I0+dmAZUTG+CJuPjuXy
	NnW/wWOZKeZi7798IMeUoNZ1U5FzuizV7VqIY4/AeMN7VyOQmdjdaPnB6Uw0dY3X8OsHrGgg=
X-Received: by 2002:a05:620a:a0d4:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ae6db29c4mr367437685a.3.1797000264877;
        Fri, 11 Dec 2026 06:44:24 -0800 (PST)
X-Received: by 2002:a05:620a:a0d4:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ae6db29c4mr367432385a.3.1797000264249;
        Fri, 11 Dec 2026 06:44:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14af0sm605657e87.22.2026.12.11.06.44.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:44:23 -0800 (PST)
Message-ID: <539040de-e051-46fe-a2f5-58e38d9d2932@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:44:20 +0100
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/11] dt-bindings: regulator: qcom,usb-vbus-regulator:
 Add pmi8998 and pm660
To: David Heidelberg <david@ixit.cz>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Robin Snyders
 <robin@snyders.xyz>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Sebastian Reichel <sre@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-pm@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261031-pmi8998-vbus-v1-0-4d805e5a0f27@ixit.cz>
 <20261031-pmi8998-vbus-v1-3-4d805e5a0f27@ixit.cz>
 <8433ec2e-0f0e-4816-b3a5-6cdd7a6d1040@oss.qualcomm.com>
 <3c21a85e-4aa4-4c95-808e-a73a6e4f43ab@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3c21a85e-4aa4-4c95-808e-a73a6e4f43ab@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX5LhukTqqrXd0
 eFKQSKVzXgkBmL1L5QekuVxL2LeMTA7nOFaTIqcwun04DOUVhd5NC4guFdT5zaiDaOTi+BBRck0
 ogsU5O8uREFsH/5VVt7MMKiSqCRMBjGHoOu2F6TAVfKB7fQWGQ6chux98FcLlNPW1VrAeVs70BQ
 rXsaZyzXXpqfJ/4Uwz463rUAjgNIgysdooM43mrX7RZ1qo1A0/LJXS+5iaHZ71QDflBYuCK9pEk
 XIY/RGbQ/eS6sO/PD+/OypTgI6MxlU/LBtGmMUGdpHjYcU4LOqvLsH5JFXK4e4ZPepfDzBD+X7i
 drxzv4WWxh/TEn430iz9qlNoOedV1X+SKQXaac+jicX1cBntRTtWfRekfLOWaTkVGmQ05SIOjfy
 DH0DLEdvBISUVtpV7g53acTeZ/DJTKr8Y/CO+WX8TS9Y6OU/4CF5OtrCvH0/bl/T7zE+6knAHcV
 Smv1f6ssRaNBBiV/EOw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c0c49 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=soiY5HRRP-u14HR2CXIA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: aAUh8Z7KXpipTUf4h7iw11A9Lg1bxKP_
X-Proofpoint-GUID: aAUh8Z7KXpipTUf4h7iw11A9Lg1bxKP_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX5dKK/uVwPLYV
 4nzugI/f7ztssX1B8Xr9AwftiiM90+3ax8MjYFCRAGu5X5SL8Dzh7KE2VO7NMLmLTgJ1CPEVhan
 t1YEt6dqRxlthtPI28kKxANX6+KvF50=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

On 11/2/26 11:04 AM, David Heidelberg wrote:
> On 02/11/2026 10:58, Konrad Dybcio wrote:
>> On 10/31/26 4:05 PM, David Heidelberg via B4 Relay wrote:
>>> From: David Heidelberg <david@ixit.cz>
>>>
>>> The VBUS register block on the PMI8998 and PM660 PMIC shares the design
>>> with the PM8150B one. Define corresponding compatible string, having the
>>> qcom,pm8150b-vbus-reg as a fallback.
>>>
>>> Signed-off-by: David Heidelberg <david@ixit.cz>
>>> ---
>>
>> This is absolutely not true. They both have a similar CMD_OTG
>> register at +0x40 which makes the driver seem like it's working
>> for you, but otherwise the register layout diverges a lot.
> 
> In that case, since current skeleton and implemented features are common, I would add separate pmi8998/pm660 compatible to the driver, without functional changes AND without the compatible fallback to 8150b?

Yes

Konrad
