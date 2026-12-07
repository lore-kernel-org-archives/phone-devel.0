Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645889;
	b=dp+Abzb2kS0OG0q6O50nNkrPztAojVm4N6AQP5EuaKmKsa++atgDES2rob4s34AyOJEy
	 XLxukFlKFAhbREcIuPfvqcXG7O6e1iiNgDgD2inrUhV2a8P6noea0d9ysCAf9WXJJwOCq
	 sjw2tMNmA8Ua/llkOBgNoPmxz2wcu6TqsBp5RJFYithEFWg3kDHg3tXc3ScTFQlWEgKPQ
	 63QtrjMGNm3YvCY5AaQe0GgkLLSzIOcvn2NlCaOMJ0HVWaTyuJ9td1a5n/763Xs8/V1me
	 aNQKHr5ebPKE66oP6Hdwe+nyQP9Kl2RVSc1D2+RKGRHNp+ynNDSANE4A+Ku4wc5o3zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gs1/WLT+XYvLcuNvMAJXyGd6zh1tRuRCaaGLpoVRYxU=;
	b=sKWcaalKclsUzxkadvtFVuj/3GfFnhbdxPgWz8aw5nGwNjC6FpbFMw0AmvCVFJLV2jOC
	 iN9nMsMZ8naSPLsglIe08HMSuS1zNtQ1vAbhhPh/HFHL+RqmixxRN50GDPxxTS95FIWtd
	 t5ijQSdrpdyFcEDkhj8hIcCKbziCsf/3DWaFtsLzUDKX43SMr8OY+d7jlDPgviEOuOkZ0
	 Yy0Y7XICoKlqwbChAjPEvb2eNMSDxLSsZRMcOYd9J9/7cOBgQgy+F/7CX4JlkvaRsKT/3
	 c4Ps0rwogJaHfpIl8hQ/yTsrfDcvJeL2mGAysHC9GGGJRXUnOPbNo5SIrfUBqzSNxcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eJDEbJL0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0cliH0c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13526606A31D
	for <phone-devel@vger.kernel.org>; Mon,  7 Dec 2026 12:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13526606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eJDEbJL0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0cliH0c
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjL6G3090456
	for <phone-devel@vger.kernel.org>; Mon, 7 Dec 2026 12:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Gs1/WLT+XYvLcuNvMAJXyGd6zh1tRuRCaaGLpoVRYxU=; b=eJDEbJL0NE25D+A4
	sApKWYqA0HIMchfBQ/V6yjQkEN6tO9O4piIiSNSjAwDWdcoPRgkpzlqnE1zqfAxA
	qjOjS/zjO+HK1EG+J73lS/XlpeliJHI1VJXe9ciUPY6rGNdcw3PX60vYohgnI346
	9DP2uFh/kgCcoFYJy7eyS6os30iAzAbnJPphX3wbMerbcWUO+U0AiLAQ8gRW5qt+
	ZAf2CtXOlAeziTUngqKLI6OMvi35uKS6ES6bHcfRJ7jZk3WmnDzvtnOYrWDqgIIz
	NDPRfsEmsq+q+10fezbfqDalLn7jg7in9+qdmM5BY9cXfc6+t7lZUeE+U0f1TEFx
	xgvmyg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduaygbcs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 12:18:07 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3ad11f50so6083321cf.0
        for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 04:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645886; x=1797250686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gs1/WLT+XYvLcuNvMAJXyGd6zh1tRuRCaaGLpoVRYxU=;
        b=j0cliH0cgR/N1IbAAWjKNbSpZIyjv+93eck1xm6C2BbH5aQ3Ae1DeWZeXKHDUBsTed
         5n8mUFJKY+6EEckIiOPd/DZfIOJxCWbf2M1ESyPnvBJJEr6SDtpquHrGytW5G8qBzKtE
         a5rOEHSStV7MjnvUF/pxLhhZivAgVOk7Zb8g6zpudn96xJ3Lp+iEoXGoO6F01zkGwU36
         tNBcrOQ9WnuTUPJBNSYp0Bqept9xr4GCh+lXW5PGmxq78PUutNsF/QgXih4jB3bzwLm3
         kV1oBeT+vGyOECVnoBzx8k6kUjjNiDVhBUBPENcQ5VaCIsn5MLYA8oxpifHniyTSU5Rs
         WzfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645886; x=1797250686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gs1/WLT+XYvLcuNvMAJXyGd6zh1tRuRCaaGLpoVRYxU=;
        b=kBiMzWhPPGBNO+oCqPJbUa+qQmmSMxV0RJYGM1vG9RmH8xmFdO2eBf0J01XZuSxDZk
         I+9Lk59d27cWBfBnFMYNVnhnXEN3u92mHz5HDdAVt2Mcn5nbpCBeF+NxiI/bXYn84hWG
         IBu++daPXwHH47IaeVjqdpL/4awmNSEF2AU/5rIAXV+Gy9hLItEXUG5jVlkH02riG0st
         dMV1984hIgQIVCH7S5PinRwPboPIpvzZIjcuwJ3TRT7lo9xevB4R4nEarv7MbtEQP+dY
         m8fWMsfWI7lCFW+HE5V3aneWcm5t2gWf9HL7R2YDlngMjBFf0idwz4juInJxes/3w//B
         oauw==
X-Forwarded-Encrypted: i=1; AL+hErEyGjBPqrOKzco2xfbbw+pi3H1H/Mg3vXGDX0mLTmYxbhE1QewT68A2T+oxAdve/M8LpiZJkQqeUEP8rA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZsnD37bnhmNeNl6ykpSisOv4/KkCl/IRAo1V+p1D26tIJs/aJ
	roH4TZTMez6RCQ/UpMlL973uCMwBPP71Xj+8nVe4VMSS4YPA7k5PJ9GHxyrsbfMxSr5LzFM6Mcy
	IuL9lMc0d1+PYgReLN3O33uvhgFlUq9hcLSTdjALZqHGTVNdq0r4dKzqWdhcmzGmEyQ==
X-Gm-Gg: AZFdTZeks8KGnzgbGP1toOprRMTdLRVkW+htWATSvLZGBlLfXpVlH6P0nBjdmxRv4na
	GocRXcCt9UkUiHaNJfGVWAoJj0wUWiJowNz67gpW0HU8Dw1MRul6oyJPEV4MDNOkUuK7NabKJlO
	+rwTscKeMz27OiQUsiVQO7lgJ6QgL8UapYANdTgV7BzIA+tsFJqMevx9XatNc8wD8rNn52A7fLg
	TgH1LdMgl2vSypCyTdOrDN2NLsMgNkN+RKASzUzhqc6a6HvB0plDHwpgVfSCdE7F/W2r8gVb4am
	qrIlQp4HUvVg1Axpt4v/Pfc/aM70AHhkysJ5RmNafZNeHLLHIDevGWAinGxRHnueJtVZDThk9lf
	JzPW6CzRQgbaV6dv1kEMJn7VON123SQ9TN2D3KevNlI0Y9ZWrus7qYNni72G7ejJUsxLCVg==
X-Received: by 2002:ac8:6746:0:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e45fdddf3mr120790251cf.1.1796645886286;
        Mon, 07 Dec 2026 04:18:06 -0800 (PST)
X-Received: by 2002:ac8:6746:0:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e45fdddf3mr120789881cf.1.1796645885729;
        Mon, 07 Dec 2026 04:18:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd40sm424697566b.20.2026.12.07.04.18.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:18:05 -0800 (PST)
Message-ID: <4100c849-7533-4885-a9e1-12360e132dab@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:18:02 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sdm630-sony-nile: Fix touchscreen
 interrupt flags
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
 <20261207-sdm630-sony-nile-some-fixes-v1-2-14a00d0dba79@minlexx.ru>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-2-14a00d0dba79@minlexx.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX4B93ATOb8UJ/
 kXkvWN9xPdk5tfWNhJ1T7Xqg6UcIzX2ld50DFOwUXJb0hMGmcjTdD+kj1vDWz7Qa0QJcB41WRq7
 uAdRE9DHiJMNajCliDQjcTygYdx5MxBe1ZqovDJt0R9vCfnr376LsGOj/Tx3IW5vAX4TuEY+mgj
 rmXjON2IxrtZKSoWfnj3bnJ8tsEFKgpU+ZVanbwd4qay7kCALFh5//mzMaeARU4ycZTvFcPGLCo
 4yjrkqUQzgce7pRpI3n3DYzPm2fVjCbumHlX6GLrEogmxpuukg6yhmDAPa9KM7XEFY3J98SUEyy
 qAT6y/MCEWb0/tJPndKc8CgQdILQY4TV+ZqdYvw82uDxP4hT9WPOye+ZjFox9i83ejtMqrWFGW/
 ich66ZdOr1tDgZH/0vPIjXxWicxA+182drs3C9kpygw7axk7OdTgYLZkNDLdjTXX7OgH3NkLerS
 HKN0Dsx5EgATRuhrDOw==
X-Proofpoint-GUID: q-8X4y8_8KImqG6-oAXg0REW2M0IEFtI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX7/wILJ51I224
 a3PCqBsavRxiuOhTQJYcTPtNgLyGtMRW+YIWybHVAUU99LMXoPnqI8PvRZ7X4Jfbf/bK3rDiOET
 o4i9auRylssMOF2Mpl18KIi9qR8EURs=
X-Proofpoint-ORIG-GUID: q-8X4y8_8KImqG6-oAXg0REW2M0IEFtI
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16a3ff cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=ZEkBDfZtAAAA:8 a=y7z0p-OAobzuFpQvzpMA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=IqjDwHP2KxQYjTbYCZGP:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

On 12/7/26 8:08 AM, Alexey Minnekhanov wrote:
> Interrupt flags 0x2008 looks like some downstream copy-paste, because
> generic GPIOLIB code, used by Qualcomm pin controller drivers, ignores
> flags outside of IRQ_TYPE_SENSE_MASK.  Probably the intention was to
> pass just 0x8, so IRQ_TYPE_LEVEL_LOW.
> 
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
> ---

Hm, other DTs generally set EDGE_FALLING

Konrad
