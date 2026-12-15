Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326770;
	b=f5k6KeG57sFMvdzHFz81RrwcS8d99GPBkv1SkpLRRiBG7yxz1f8JYBayeLxKj8g+143B
	 9Fjy5eM+mA8VePwm2OllVjO2/zpUngdZB3mM5OCpl2sJMYnubSCQzEsTxIwdreYzAXjUG
	 AwpCpt9WBSh/k6dwx/D77UsDEXUe9kD0bykzi7SBF8SRj+brOdyJMONuvt+om9MlkgpXQ
	 OOdHFuMAgTLzNNt5vx3QEvYGmzqCTCCOqYXhWvAEh4xePhNBlP8mPvEGPuhATTh/v2dds
	 xblCYq3O6krRoYtc98Guq1FZs3HILuF0EsV/RqBlY8G5rhDDwiWIa5Rrmq9Z9s353oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
	b=4m7MFX5EZUajhOb3BUaOpnfRVotK4RsYG5DMj6P2TMp7sKPAIZr/B3OX94G96Wh8YXit
	 otBqYq/Sf3wRfCjCf/h+uZv1EnIWIJ38pfs9w0z1eq4YkJZl6NAR0MpAt9XMVy21uAHqB
	 THx/mhHW8DR7KMzEFhYMZpqBNC8W6Tr16uKw7wq/wD/6MbcL0r/sEmkzIswCkjlZDs3NO
	 g2VBtlvNnphaUu+EMZqnznwPPy5nw4H0xSLuKaKRoNxpyeCP1Ac0HCEB+o7SK4ex4k/Ja
	 3CFQJu522FSE3SfiXaJhV8N6NegZmLhcv+eBRUNjj8+ECzVq9gUIYal0VE3GYl4EWJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDVtXbQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcmToxpf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC30606A321
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC30606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDVtXbQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcmToxpf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53F8b144732
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=; b=oDVtXbQeoM0oblOl
	hNn7CDwqGNcBWBteRISW+TiBJs6ItqIK5WT82wZa3Ryf/r2sWMmBtMxmUOnzeIRp
	Kb42b8FcrJUPWcdCmTSkLSmqO4UEyVo7UyFV2uMpDX3k9+isXekwhnuIFENpGBcl
	BUTK659c5MAPujyKTGxsKsw/3GVOYcuUbtIAJgQAdCAhy9716l6ZvpKeiEdA/WxN
	gU/98ymm5OeQRdIu0VcgZkqvuZr5fTdW37Pmt2uL5W4J/ht21xzhDAvrKCaS2357
	IYGIPJBpGbQkNW7v7qjW3MBk17ozraN0aBbKYv8VLXrAPCleLUsq5sddlVbOyrwM
	KFb9dA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh1kb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so690371cf.1
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 01:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326768; x=1797931568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
        b=DcmToxpftiUs/lmQTNgiBt0P51dVXkpHQm4p5nVaX/hdMS9PXh4MaQyhHYRGsFATRR
         9Nv1qG+OcsFh0ry0r8Iz5QaXgzaj+/em1e4HcjzNQi0UHu7N58iohpiCwZtfpiGuTfLr
         o36dPFe9J6hm7NTWNemEujBKXxdRUiWTammozs/1VI/1bfN+fJqCvaMWb18gUqcMR1Ql
         ea+DPMXMSOr+iexzX8n/zW1X1sxtlWrdx5LH2+PVKOUu2ht4TOQZCtbHW/HEeqs0loPQ
         UUOpz4tMh7VrVzHXKywP11s/rsTBL4Qnaek1M5SumTtNPaS6wZOAyuGrxJ5CTN4Joe6F
         oO0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326768; x=1797931568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
        b=yrCjqBkywE3NUxxK1NKXPcW619yS2Z0vJN/yf/5Wgb3W2STDa/8EylQm2AsMsh2dX/
         0YvgqXevm8vLxVi1O2OJNR6camdI9tgobEYflx13+cH60Bep9Fwm0VtFBRxSsedBvpMJ
         rnz0F5XSIKqqqsECX87lDkmWUbuShRQQaT9d3MkfrAKKdas7bStkDmnEvAkMhgBBVf/N
         22y3Lnkq2pJXO4SDIEjtK0Hx6/83zH2MjAy2Yuv91FVy4zXZ5W2kVdz0A3AM8Gz8j6Tp
         w5BVJsz7y+zLiB/8FR3ASJfFCVcPDQnstF4HvCRa4Tje3Z/u8CrPmdJHv1vgcwhX2sK0
         UXgw==
X-Forwarded-Encrypted: i=1; AL+hErEOXuG4V2P/coPgyQsby9XlTjVHYZf5uarG02CcBljeI6DPHdwHaHTF3XIMtPNlgVwQ1OryTq7RV4DzBw==@vger.kernel.org
X-Gm-Message-State: APuU4Z91s2NR3uzF5GJseID+jFgtxWcI285MH4qNNL9lQ/43ALxOqQ68
	C6UC65O9oNeRaZJDguGTzlk2v8XjS5zE5bf0DNqVybdlw5aQvs32yZkb1uPDHKj0wiILQh3jgt0
	S3dAfSBDNSQFgYh/tekuZi1MqIOzJSXhYqBsrz4TiXEQcW3KpQbpEMQtKS2f5ll1RQA==
X-Gm-Gg: AZFdTZe0iMhcbblwoGPE2WwRTK2W8vCesK6ZHqr6vbZb/hiaAWqLNF8Cg7Wn1HqQGKO
	FNBN/ar8i6Hfd4rcks59tV5fyMFGo2gkcPE7JjKwy5Kjfd2ELU3e4Tf7F2kxM0vu7E8oV9Lfx8u
	K9wehrR1BRtQtmV0hmRJ+W340usxcujA9VBE6IiqMTtetTRfWmkJQmMzN3aV41okgdUQOq18jx8
	TraJMVEZ5tH7E7cqT+F3THyUgjxcy6ALvLyBoa4+tOPxiugJLjxiZVS/XN2zuHaElc753XYMKDT
	JOLBdvfDkPqUb1P1/NifRJbapPnh1hQGV9UJUbKzW/VMir/bE9OJF0DjqfnEqCNFEY7sTlvXUzx
	TKgci1Mrrpud61NWuy83ZiRPvQ/zQeYgHHan3POz5/ADh8QMiVjzBk8t7x0TJBIa9+ROmjgg=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30461461cf.5.1797326767739;
        Tue, 15 Dec 2026 01:26:07 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30461161cf.5.1797326767151;
        Tue, 15 Dec 2026 01:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm36128166b.38.2026.12.15.01.26.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:06 -0800 (PST)
Message-ID: <3911ea27-6e56-463c-9d91-08d316a45ebf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:04 +0100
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
Subject: Re: [PATCH 07/10] arm64: dts: qcom: sdm845-shift-axolotl: Enable fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: lua2KboWqsr6RPnX-C2btCrkUxP6ir9u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXzP69rycReGRR
 U9Mht4KkcrQCatdvWGbqqnXxY9Om5nqTJ6YL50tRBQ0JckhbPqiQ0odJKv8+xKlQ5rOynMjHZb2
 h5uoaI8jWB7rgK2gnSoqzZ8aXU/hDvlWvRim0Z2Mhf8Lhaoj/1JzT/RaSvTMNOpb8uGabBHWCJf
 du0FqVYDDiI2f1wzRCEBwozP2Fm1KlsWaFncar9RCf2nuMFjbTl9w2OMd+uagckaixveGNXEhWE
 RqX4Gk0LFQ09NaFy+FJKLw2imRLxWtxDtkBZ7xYZ17WP8jWDwTl2D9MlQH7xej6S/V3eMl6pssX
 nc0zs0xSAmcYZd8bE6zpkYeRUr1YuQOJCNgx/IzQVo3fa6dsCLUJ5+2rMjcsLOMPgv9BWRUMJex
 /wzU4nM/US/O2Oc/weA+kKyGDolBzsCrABc0d5SMsbO7i5matqrEhoV4QCV97JpLx81+yRAuSd8
 K7qsbzT/IWd1HrnetTw==
X-Proofpoint-ORIG-GUID: lua2KboWqsr6RPnX-C2btCrkUxP6ir9u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX/LHxnj1c5e4R
 Tr5DO6/Q7UrlICdYYiO2X4FOX5V9FhwmjcDarR6PsIRQrNDuAWZJAaQ6/kSybOoQkvboYWi15f9
 ETu6ikwsxt1sVlJmHOPoUakWsTHTd44=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2107b0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=PRGuVaguvd1y0CeYFeAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on SHIFT6mq (axolotl) with its battery NTC
> thermistor coefficients and populate charge termination current and JEITA
> temperature ranges in the simple-battery node.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
