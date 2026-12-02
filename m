Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213473;
	b=3VbhJKMvWFyMa7KHafAAiUsX7PiVesXdj6GVxGW1sz5sgX1zOQLzfJ+Lro2BNFS/E+RJ
	 M67mXM8pJW81TY14eKQ0oCvdV84KzhdQvWf5BP7JVdIx5P756QgrqpWTwztG9SLsO/n7U
	 hvsr6O5PUanpL7EFR3/1c5MKyMX2FRws7yyWMSHuAYh/UDakIbAqmrC/UIVq99dmgoVJ1
	 0apQSv5cmeWTCaN9LWgA1r9LVaFmVEBXy6hUCCY3tkyx83GXYdK8y1oL0SN5jdVccMiKI
	 CN2lO78fIJVDAzXTb/PA7JqJRg4ITC96A++Wdz6sJr/4b2D6u2Fd0jGo67b3lAKSS/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213473;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fWnEzoq8z9vHW39km5q66gENXUEYrL60+6GGHpKMrgA=;
	b=iQw0XAiBzZz6N6gJihT48MZk8yGvVzSiKBXnQwElWyUB2kvXs4I5nr4kk5bKEESqFSkh
	 Xr0d+swFx7ulyLggv+C3+Re+M2MX63/sfF256YmuKxRlIrXoZRrDdkDseJ3f/obTTYj65
	 lCQ8qB/eZxLVR6+x9OpFRPsYclabjYQtv1o/GapO31pGXEgPjtpSj2/wAXKWNEadmsrmH
	 uRXfcESabBiMvLNbiGDSBP/QubO9+C9ywL9YTW1syj4Up7qDwSPA1dbCydDGOjaGyuoHB
	 bLCNhaE0vtXtcHM+tBiAafzXEkPkJqlFlw0SeY4K7U4GMX5yalKu4csG3usZpNg8CBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbaaOWO7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QvR4mMRr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90684606A330
	for <phone-devel@vger.kernel.org>; Wed,  2 Dec 2026 12:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90684606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbaaOWO7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QvR4mMRr
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2CArXO361877
	for <phone-devel@vger.kernel.org>; Wed, 2 Dec 2026 12:11:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fWnEzoq8z9vHW39km5q66gENXUEYrL60+6GGHpKMrgA=; b=MbaaOWO7H8uhJ/mi
	uxsMsYuse1uDt02/RudkyTj+UtPPHq/aP2Sofa2jgVOMZFUOsNQVXSriVLJGw6P4
	iO1N6f1XIAyO43gCuf6hgA67Gb1Z/s64CNPyedeJuk7ZxkXlp9/DJGDjFYXez7bT
	8tnsPFgWjX6IL+vjW5K8a9BdjRvZx2Vs872LSSkZTCfT0mZOlzcGZ3TzhSDXZyZy
	n/wAT3nN+S/fL49lVN1d8SGubp3IVzB2rh2FXP3EmJG+lLr0XorDRkD68GavJ2pt
	pQqrfj4dk7XHeABhpSrWkc8v/ep91lQB86ERAPK6ugPYfUzS1pihohO7MsTAA8jx
	epZSTQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y002h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Wed, 02 Dec 2026 12:11:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94993a54a73so130318485a.1
        for <phone-devel@vger.kernel.org>; Wed, 02 Dec 2026 04:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213469; x=1796818269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fWnEzoq8z9vHW39km5q66gENXUEYrL60+6GGHpKMrgA=;
        b=QvR4mMRr2zB92JOmhe9xLkEcYqfpPYU9jAMeU2ohOsGrT6N7/MYb6FXIKtE+N32zgV
         F7h8syweChgRKxCtFQfB8DOD4bhYaF4VHQOYvW5Rj61ySodmM3zBjPLXZaBxBlvDAgyG
         BYNiMQPhWtiIGWjZAlxIZitBU6CMfSak6QRenE7PzGdwSfsCJtFE7OdijTbcj0iVY4n1
         T3FR56lr4a6uB0pb7b8qkr/UJFlPfStEs3292J2bI5aya5htfdud/Hf0/LsqhIXh4F9m
         qmSMOzJg7Qcij+57Zn2mn9wrEzOXi6CjzGrTMj0wCOZYxVlcSXtCM+YA9p8zv9NmKYpx
         yTUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213469; x=1796818269;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fWnEzoq8z9vHW39km5q66gENXUEYrL60+6GGHpKMrgA=;
        b=O2NsZUiEEzbrmvIt/xfZK+iTpyRuxvCrXZlxzAPNHUmXig6jGtAh48p3XFPT3DSSnC
         kXYz3S19ZcaAQ1B0zDL24I+RPz/MEKUDlcKw9InQp+ncdUj2kRwi61ijiultOOt2cvIp
         n4+HrXzsFH87xbD4V7TrYkNjpIxXFXZmglpRG1xW6mh93KB+Y3ZHRSTh1SBJzdT/snyA
         BJxGp76Xnz56gGYqs8ksm1//+yEs8oDuBm9bRWFqUFuC4eHUCSJGeFAIlymVcTBtRjf4
         ACqeB+P9g0jCL6Mp/2N4DB3zxj3gs3u4I8SsDNFS6O7ojdVIZcorcMqkYQProsX8Habp
         0XNg==
X-Forwarded-Encrypted: i=1; AL+hErH9IASDSXj4vTguk7PS46M6LHMvKtNtL0SVqFtP0u3OsXODU6gGko4mt82slKNP8S/nclgG1IMGWryyAw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/sBzoAxhjfmnY8LcvpvW1icZQszW/oObuetKoyupDrHP7jvYaQ
	/7JhpZocLCk3O30VhiMw85P/4FbFaKGHgezTYvptitkHeTRlxWhvsDAL0S24D6cDTxww2uJb70R
	5WDtScz8x2SDA9yKOMS6aLeFhY8gktmmkYbmwilTFDyDClIL7DT1kMdH2SkMEYnB7Nw==
X-Gm-Gg: AZFdTZcYeco9vjJy5sBYwoOhk13SR8zYfhCP8o/em/8eFUV+A7+sPoL01zn5+pVqCy0
	JlcYKVJkE1sWnL8X1D4Gv050kXJj2fKUQTm1usnEhxeizgXQaRc33kmWo8Woo3uoZ8TrqSbZtKV
	txVb6V/EriWSNsYffLYBdqj7dZH6XKZHjhUPsuPAM2YjRZs7K6ajg9Cb6lXFw0Z5GoEF0E8RxtV
	YDslBIoe/mn7uXDim5e4+rkr2gz/W54lSOg3WGZ9NoMKJW8FFHrNFfdC05+1OvSg8RoqhfLw4pE
	jz3ZPp/QgRhmOSfShxuZMImkjc+9y5qWbVq4umAzcjI9DjQ9SAov1dJXyG/4/XjOusiZrsGiqU0
	mD+cCId32D5Kz5xcToy1lr5CglikL4Oihm1KQL812fS8oFu1ulo1c7BLQQN39ibEgDsT4Bg==
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr6294059985a.5.1796213468679;
        Wed, 02 Dec 2026 04:11:08 -0800 (PST)
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr6294056585a.5.1796213468280;
        Wed, 02 Dec 2026 04:11:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad00d2asm1386090966b.3.2026.12.02.04.11.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:11:07 -0800 (PST)
Message-ID: <f7ff77a0-0857-4a8f-92d3-bfb2cbbc9a9f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:11:05 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: Erikas Bitovtas <xerikasxx@gmail.com>,
        Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com>
 <ae9fda95-6144-42bf-ac4c-ed9c59628c40@oss.qualcomm.com>
 <354e99d1-da3b-4ce8-a52a-aaa4db41cd62@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <354e99d1-da3b-4ce8-a52a-aaa4db41cd62@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 7K9-M8lIY3QXzMO8fLOGORGkstxPbXrv
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b100add cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=OQN141zOAAAA:20 a=cPpcPW0Zx1CZm1M7MnwA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX6cn8VgRF4jIE
 jJBGhvN83B+cjThshmMF4374/bnJxmNHmMPOhdB2nTDyLwJyYAxBOrls1BKSpGsw1tOHCkaXY+H
 WD5GTx9iJbRZYyk8X1WzZZirk06RPKW/zs6EVvCc+JwpEAcG8KDQF4RnNQu6iCSih59ryUlizy/
 1QyM3WNb3s3GToI/Yz1aG8uMkbuXnq8XL0HF2RYMphyXfsMxlU4oLNYcFt9vf7x5ekSPBB8D4hg
 ageHs4GKr7E48Zt7YCDhq4fcKz5cagl/no87Kj23gU3gCUnm5gMO1jCir2dTlcpT5gegDYZoxFT
 9sRMxAj3ZZlUNYIB16B9s48zLWII2JFgugWGMjVrPsJoEX1+aj/IDQi39up2caMHvSxIxfSLZkV
 chlvyBZaHDPulz7rm6QP1xPBQxzGznr29MgER9Z1xJFZ0+fHOvuxKntGtqf+jx/Ik/+p18YMmsf
 fTCYmvKVf28SR1FhGfQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX2NsHXT4ClZcb
 X+hBO0sRajzIefJPEz7LugddSTL0DH8iFiWTR+1s+WZYMZcxIbwZrNcOVXpnYTrmeDWW5RgCBG1
 jBTxEBmkfYpECxauaAVSe5BI47mcwaE=
X-Proofpoint-GUID: 7K9-M8lIY3QXzMO8fLOGORGkstxPbXrv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020048

On 12/2/26 1:04 PM, Erikas Bitovtas wrote:
> 
> 
> On 11/30/26 13:01, Konrad Dybcio wrote:
>> On 11/23/26 2:02 PM, Erikas Bitovtas wrote:
>>> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
>>> which includes a fuel gauge as one of its features. Enable GPI DMA and
>>> I2C controllers, add battery bindings and enable the interface PMIC fuel
>>> gauge.
>>>
> 
> [---snip---]
> 
>>> +&battery {
>>> +	charge-full-design-microamp-hours = <4500000>;
>>
>> This binding:
>>
>> Documentation/devicetree/bindings/power/supply/battery.yaml
>>
>> accepts a million properties. Does your downstream tree give you
>> data for any of them?
>>
>> Konrad
> 
> Hello Konrad,
> 
> Samsung has its own bindings for describing battery which are different
> from batterydata:
> https://github.com/LineageOS/android_kernel_samsung_sm7125/blob/lineage-24.0/arch/arm64/boot/dts/samsung/drivers/atoll-sec-a72q-battery-common.dtsi
> trickle-charge-current-microamp can be taken from
> battery,low_temp_topoff and constant-charge-current-max-microamp from
> battery,max_charging_current.
> There are probably more, but I'm not sure.

Right, these custom properties ultimately translate into some
values that are either directly written into registers or that
influence the values written into registers, just like the
upstream ones (which carry different names but often similar
semantic meaning since they both describe a battery)

Please throw some clanker at it (or well, I don't insist on that,
you may as well do it manually) and try to map them.

Konrad
