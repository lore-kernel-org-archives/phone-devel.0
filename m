Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326874;
	b=pIv4dthl6lSe3/ZDzU5qbppXHpa0tJqIjIIqbH8I/8LtFvnu8WfGY0/VaCvDLBVkjiaq
	 JP5srK8UpBXKLgr397UQ4oJKLEMVXFu4eszfn4QYZxwLbuB/1hC8bS5uhPtc5kpHusPGf
	 //sjOM4a7y90aZaNgDH4ybdz0jb6uhDMmV0L5TVx3IwSgOUGmN9s2heann+OK96wBb9Mm
	 fst4fn5HGKjR/SV+LC2dGT4ErLWVaVxi2BSg5law6Axq1TF/EilpSb+iGAizW9wd7xZjD
	 t26eaeVWhsckUnm+ce18oc+ngiTNfKhyoWrO+8fIY9OTHpgE0/oXFx7ZlKzRYZs6ojA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
	b=2ujiJW88VRmqZ4Y/ZLBd8B6wyufweXpGtiFrk708ugbgjB7850BY/1TQACUPJ8HGdukg
	 Kkhk4VTQmTGsXUi9VMls3XIwYt18cB1/7O1oqCARehurw4B+OrAU3+ND2tGdaWT/NHzdg
	 w7AmtgCBnvO3MyCKpfjg93lTl/7D+M3TYD592RgOG8ul9jwWUvvotJmBT2oeO7dKVHdES
	 Z4ASOJaxL/ZZzf1BO9M/5PLQoHogqZQWKR+NErmDVLG2Xcezr+wrI2rbMhwGT6gIOuC+v
	 /1jX6sF/w7M4y1LcO1B66hpKBUxlXnLre5neEEplw7eXJSqu0WqbPhoMeEuFEIyEeRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQ4YGdBy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBI4iPpu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D61606A31D
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQ4YGdBy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBI4iPpu
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nEgF1748469
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=; b=dQ4YGdByaIBFrUdD
	Q16SNFdYJke9a4HJc2n/ykwE8FA+HmxHZC8wI9PsB9E9eefNk2BSll7wQ3r6dhBO
	odU0U5D+ducIu+ia2ruYAvAhVJDMvmtIzYl6js5KeZJPBa1xGO03yj46Ywb8uwQp
	0RIRR2kBW1qJ+DW8e6FomQPs39YAaVWGss/cr9560jF37n52U5ha1PVDlJwHGdcW
	BsPWg9OEE0mReG6a2/DX5LUIO+VzOmW2FnDaH2qGYWPcWfixuIcPHawTW5lSxHk4
	4MqQRu5rns+EnFsNG8/bx2uqP8JKX73lQnSVU/fK1tfRmY25OYL74hUuIOLyXIsp
	EpCk3w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0p6d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1043081cf.3
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 01:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326872; x=1797931672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
        b=gBI4iPpuvphmHA9CBeG2HR2nY557S+YQWoN7IjWbYtxSySX+ktDS/bMmBWdZiDu57q
         Z3t39Pl0xqRIksEpK+w3hSEKS+6aKGleDEuCed1uk8GAfWnua4HiqgGwKVkAdAKk5bbE
         aaZMp7z4N1D/DL+Z1yCmaUapCRvQHOIaSGUhbteeqWkxlHRGAKBcd1A1piYPMXAkjyOF
         kZD1EhztcXrPbGqAzPn+Has8R9MIQLGF/7gT7PuuUL7QoMP21BgA2uYzNvBwOxdTGsiT
         2DFBTHpiRG6jtFO01BvdAhl8kizbaOAVvunTaRK/K7TYCE9ZZx96T75x9SLFZpBh6vgP
         PVRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326872; x=1797931672;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
        b=rD4Tgt1kYAD3hAVgxovcXI1/4YJXQW+N4onrp9UoFjZBAfYMA92uk+RuvLXJKo4XaF
         NYTTZPzgl/rFABqD57FJ0f+U92CibrioRJzfsqBA2q+G/qC9lussU0j2x88e5wsIk13T
         1FdljE7WbLwVYFVBMTQpCcqs2AGWCw2CjBgp7ZlDsUX+4kMQH0G6BWU4VBeTJZrSPmc6
         nstwBIikhBjfqJRqm3tTLnHrx1DvMlIQVHb0UPpjCkGjsl+WnKDGDRTn3bBJ4Q8hzcRy
         6wZiP6tnFRGG0gcEZZ13Rn1KL5jDpJPa6Rzc5TFMfLrRQ/Qtq9U6WCA5eni5Nv5ylGhZ
         Zktg==
X-Forwarded-Encrypted: i=1; AL+hErGUEweUwZnyKt2XnSNzJT/tr3BBMcFAc3Iz+n2Aez2c/q8i03y1L7YrrMu7KCX9pXisoTC4XjYMRj2pOw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8+AVZ32wm4g7zn3VuaaJN5wZxGpk0gzZ0NO04DOYbcKCQHaHXN
	b32D6BS6lS0wB7FOIHeCQEayWu4WpSScEUL4R19jkABdSoX6G86R1R5RgdMr0F7DtU7b4OtUuj5
	usMqoSTC3dIUOT+uUK1VSPpsWeuJGrw95dN825JqmzcTaLBFU6ggDrybLE8/nd/TBBg==
X-Gm-Gg: AZFdTZfpHrUjm9B4sEz4VbQ5vOUG4GW2/LIqOyLwb9pkQURX+sui7SedbbabhO3wR29
	+y/IN/cNQZHlcuzUxQaHVpE4gtJawUEmvA76QjUW3FPLr0C2W3zoZY7StZSQwsmYnn522jV1nRN
	kRiHZzNh4124A1P4T/lXk5SS6bRuV9q0SfhLlqzo7eJpB9beirARHJoRxYsp8a8xHYIC2mgvNqW
	bN0ZKYTQEqazoXbXAAfUEmuPcd3C8s9bDjmVzzNc+dQ7kZpbO4Wolt8qktlv8MPUgWOBGq5okFm
	IDtJE54lbjnbsnvXDmOwGMvbmIYAugLI3d30qCDsNhC869GUmJicljSQhmavKVNEglyDxLP/ouY
	kpDfKLsIvN7O8Vt/l9Ytf3fz5eyjzW8EXM3Ffi/JlBBoXRkpZPpDKSfOnZpzx44euyFHJa58=
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr38340531cf.3.1797326871922;
        Tue, 15 Dec 2026 01:27:51 -0800 (PST)
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr38340121cf.3.1797326871354;
        Tue, 15 Dec 2026 01:27:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f88a7sm36747966b.30.2026.12.15.01.27.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:50 -0800 (PST)
Message-ID: <6c141bb8-a202-4336-ae33-1e54e79c994a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:27:47 +0100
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
Subject: Re: [PATCH 01/10] dt-bindings: power: supply: Add Qualcomm Gen3 fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXwptvGddZ/v+n
 yZZ6n0TzotQBqyKjduogD9twPpe5KASH6ixYd+VKU6uKmnhaTQ4pk2sUu4/avlwCTvFtgnMhEpw
 8F2tucQU92R66IjXf8Vj1tLJbWLWtjo=
X-Proofpoint-GUID: oxpLSmODoMsdExFieBkR4lPlrgQqdC6G
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b210818 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=aV2UUagJRzWls5HVjzYA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX3nPMFZhNz+7X
 6C9848eKAgOGXEbl0VX5DzkO4tDMfFeZX9utZS+iLSFrhxjuY8a8AOtGGMi1Ndgw+6riP5j03kS
 WYxP2E93rRABkFnSDjft0HZYN0qUoVF0MfqeJTRl9PfMZ9zvkiQ2lMT6EYmKktZmEyVY0bl8F31
 6Bnc4Zg1yAGVPqDvsD3ej944BiikA8vHvJ0p7dDxL2UtMoVPBz557H/iLANRux6/OqZtLxGVyAE
 yXuW5+EedylYMJhiQCqEgYGwKGI1j4VM8rdT0zqwv3cVE3j6V9FDRoAoxZrzUhE4loZsOoJnCoR
 /9oMoL4kCi54LJ26eoACgorEhZJFxP7zkZUJnKkFRMoqeTaqxmJw7dQ57uJ+pCIWe4P0uqLh1Xn
 2uNew+H1TE7GDl8Ri6jnOKB7Weis4oDNT13u8zDrdFYTpR9JMo/hrQVij+Klq/hzLulekNtG0v4
 JzDhWrrqrVvSvX4Q4MA==
X-Proofpoint-ORIG-GUID: oxpLSmODoMsdExFieBkR4lPlrgQqdC6G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add device-tree binding schema for the Qualcomm 3rd generation fuel gauge
> hardware found in PMI8998 and PM660 SPMI PMICs.
> 
> Describe all three core SPMI peripherals (BATT_SOC, BATT_INFO, MEM_IF),
> the three direct-mapped SRAM DMA partitions on PMI8998 (DMA0-DMA2), all
> 16 hardware interrupts, the RRADC IIO channels (batt-id, plus die-temp on
> PM660 for TSMC oscillator calibration), and optional board-specific
> thermistor coefficient and current-sensing source properties.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

[...]


> +  qcom,battery-thermal-coefficients:
> +    $ref: /schemas/types.yaml#/definitions/uint8-array
> +    minItems: 3
> +    maxItems: 3
> +    description:
> +      Three hardware coefficients (C1, C2, C3) characterizing the battery
> +      pack NTC thermistor curve, programmed into BATT_INFO_THERM_C1..C3.
> +      When omitted, the bootloader-configured values are preserved.

This is *very* "eeeh" but I don't have any better explanation..

Unless maybe +Kamal knows or knows someone who would know..

Konrad
