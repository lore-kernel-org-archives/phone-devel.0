Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917040;
	b=VgyqR7vU/gcogFOcZer4NUFeKY9KdfAkCjmLxl1/6dG+HswH6BjLT1Ia7VSE9t+aJC/E
	 8FCfCMZw2RwKR8fTaMn8Fl896Kz8jCkx5rde4FJWb9y7ZkcatMmljSzUQHHIikNw3qhKu
	 LfyK3Ok72eYKyB7ba+Q2VDH3AKLzRN+dGPCo+dTAvJ7Htrt5IhZ/nbe7AoqTO+DW8khGh
	 m+IanaC5DHqC5cgURiwSNFw3WSD7w7h9ARHihBa2P46NHPtqbsZ6i/qO5aLHUwoJGHoZE
	 QB9q/Dr8jx9cSKMUzMtoK/NNrAljY3ibWL6wCEAvIzNKT8FYpKdDft1sN3U1YQt5vRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FNbUXZYbMSxARCJGgNmsI5XXZ4F/UTQygSnmVABT2Lg=;
	b=FlKdmnJ/p3+57RHmsu3h6GIQozyELoHgwk98X8u0o6PBQ5iHSGM1oY+w1Bd7cKScVUwM
	 hsv7Kqrq9cECM+ZiZ22Xag6G9nnhdBtixuGLfmZzjn23tlgjiA37bWTUUEE7HtYudh1vr
	 FNUXfqzHtJmKnt1ohIPfmIOj5DtRtBYlzQ6yLjqgySR1lbDqev58Lzrrq+3oMs/TKBpYh
	 SZGJhj6lLgpvjpjNUIjpEzI44usFYyFaLpmQIk5NM2f8Y3UDE7vltyF4wZBouyA59hVBv
	 kVV/MQDXZxAKYQI9Im+0ElD755EtDHXY+5xm09n4SrwtgqsPgUcj0fe5sK3P/w07GqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sk34Smig;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahxMjpZE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6E3606A325
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B6E3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sk34Smig;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahxMjpZE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUedL2509808
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:37:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FNbUXZYbMSxARCJGgNmsI5XXZ4F/UTQygSnmVABT2Lg=; b=Sk34Smig0/PmrpgH
	8uEnZbwHDR90Jpa2g9YBoZtCa1VG1pd44UjzqeVp9L3sF0we1yEcIyXJeOWisEVs
	NCmLp7rr5X0H1vadL4//NFEtIyghSNadFiYzjgzciXPFbTDUOEqm0Vjim6Z1yAgr
	BgG3ZmyGCsXY0R2iUM/5bGh5ufJ9AdYW9wlXO0a8Cn4zOORNWdjVFNy+m7BeLv4c
	oDSMipxxeV0MaPqrKTOd3QT2a4O7Qa7HDLV6wJW+U+SE0J9XQKzFkb5dPgsG03cu
	mI+rXq1WFYRtq94oQ13uNgox5Yunxj39k6cu8L1yhBkFqrnFuVaFo0ilMGA4fs3U
	UvlQGg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1eghpt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:37:19 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-73a1cf1638fso62954137.1
        for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 07:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796917038; x=1797521838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FNbUXZYbMSxARCJGgNmsI5XXZ4F/UTQygSnmVABT2Lg=;
        b=ahxMjpZEpGX+FDQW/pN2ncAdHhgs0kx0ROGdOGrX5TnraGZfp//16ma/L2dWL+LEER
         ZviPwq8VrxmGREfL12NZBTbYTqPigeZXPqNs7SVG1MX5bopNTrPSsLtAtimtA1twsWHF
         HUbX5J/bpOWNf8XjebYkWW3nki7l5X++pcWurQ8ts8mniB7xQcYKzWnkLiKhCD4V2KH9
         2KYLKAsutddxPdN0UXPMQGx3ntY4zzY40OEj9M/+N8+O3bbp5XSZBQVyixlcXF/naqNH
         1HbaWWCQOWQlXCKdLt3nWrU5UzuPWTEwcdQhBuk0XL3oxKtE5phYo6yjtioeHdGRtpQU
         2+VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917038; x=1797521838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FNbUXZYbMSxARCJGgNmsI5XXZ4F/UTQygSnmVABT2Lg=;
        b=TMCXXwIXq4mhfY3Qd3foiGI9MKr0KNQUnbJJrfEI4Snutz7rriXY7+x88QIh/gSj15
         R/APz/52U04rK88IuD02a0UY93F18oS2lJf0x1XbzJdjE3kEjJCnXgLrizUD6vP54QPm
         zIKS4rjXUDXidbdxTa7i1XyV1HHbTDSn94pKIleszGNKLTlrogyTQc/WrKADDN8xpA2v
         a/p66ZlL7/6dqvkiqymQpUEf60Met1iUBtgm4a/OPfgtc97yAyOrH8GnuiThfLHZivE/
         Nfoet8j1ldw2b3LdOTotJm+c0xo6cyCbaeNS+ezqy1surlcyBzrzUYkjjMYfkS2XOqov
         hXIA==
X-Forwarded-Encrypted: i=1; AL+hErGpQR+/WyXJly8hIsKQYfzRYiO5+5AoVC4t085r0iOkLqqzEK0Vya0maaxZK3odXzfF/I16/m5loyg3Xg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEOlhuxfvAX9hzQrQDx/FJCBWiIdqNsUpI+4EPAhoHHai9J1g+1
	QRKYsin/JKbXs9aIhoecI2qi71K8ux3uEGNdlzXGD4aI9261RNt17JZRZ+CeQHbgyhp7vCt4MS9
	g0wqIZwriB9ok10Fj3LVp54wm7zfXWBuEHkUwZqKhW98OuwgvZT30PjLgHez2ZGrz2EIzSWDnFQ
	==
X-Gm-Gg: AZFdTZeKYzHr4dgF0rdbJl2runFNOJYDXwFOSZlLrjydnprtxb+ZKra3+5cXRv77nd9
	hO9nNrjRvYGnn5llz34AmuUkAp2b2WIbfqgEUzK66S+KoS0QM+AKo4AAniuTS2jlxEMOIvMI+kY
	8LOe9RibmpfCiu7wed4xni62QCNInQzmDXU6/VAZAnuZkhbt5NvIszM/dRvXKqoXMeoRGdPDe19
	uHta+BK/TkxjoIqAYGWhmGNz3Rtbon0RodDETAfDBVU8IEv63dsyF7waDmWenCSj2V4dd4nZvYR
	1WhDTHoMu8dQnuSZveua9gLcCY76Iql0U4pUW1t5+0S/xwx8GL0p6jG0Ko9rfZiITr64qXo+5o2
	jM58sSzn38XE0uxFDcssfLxOX5eBFhuRJLpvrDfJqVeFSafhDtQLr52GSAzpl6a2RXaebNoc=
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3266935e0c.5.1796917038414;
        Thu, 10 Dec 2026 07:37:18 -0800 (PST)
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3266915e0c.5.1796917037951;
        Thu, 10 Dec 2026 07:37:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c114f5sm203137366b.52.2026.12.10.07.37.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:37:17 -0800 (PST)
Message-ID: <cddfdf41-0590-48d6-b424-6e978b03e6da@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:37:14 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Xiaomi Mi 8 family
 compatibles
To: David Heidelberg <david@ixit.cz>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20260915-dipper-v2-0-cbade54919ee@ixit.cz>
 <20260915-dipper-v2-1-cbade54919ee@ixit.cz>
 <20260917-heavenly-weasel-of-criticism-1add6b@quoll>
 <b324f0b8-0875-457f-936c-89b858d082fa@ixit.cz>
 <0fd3e0a5-33f7-4bc6-9146-dcaf035c3ef5@kernel.org>
 <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
 <59ee0ea9-64ce-4cd5-8fc6-83557aaeaba2@oss.qualcomm.com>
 <e5349413-8d9e-4675-8932-d874937c1e53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e5349413-8d9e-4675-8932-d874937c1e53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ac72f cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=HjORF-uA023Pm5YzAOwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX9NXzhA+t2Dj8
 IjQI0clhkJ2vhofeHpGeucmTSwjRn23EHZ2uL8T5zpT9yxXwgBChsLaLVtj+Sr5yfKgxmklz0cY
 TndRLHOr2iSv7uNoLxWXn0kDbUkhlsE=
X-Proofpoint-ORIG-GUID: 4j1vkc9yspMINmgJ4Wua7H9k8fc5uKir
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXwt1O5IbEvw2N
 sRJXOySl8ocDVPDRl12FoaO+oeb60hXJNmXu0EDU1KHLp23iozuxELXipiEib5GrbY8p63N/f2e
 zOr4My8jIZA03VUI/Rx/lVh7Lgy58hROYzviMHpoGePnOXgQqm0TrioonJphsrqPD4mKWlRrb6/
 o31EB+PCWP6yVvfxyROBjGca4L2SOx/ZnTaGTjorOMajq4COKC8n6eY2DQdlYhnmNaEvSW3+8fw
 eFrKj6+NzeQk6+sx1zSNe/3fArJ/SoNMtvbKVam/8I5CcmZHDpzpa9f+u83QjOjsgv1C/BPrm/Q
 wAj1ErcGT+EHyVBoItrRNqFDuBAc/SYcDLEWFfaNuGKH8JI+BKD4wNW0BoHHG3CusFvKp7o4GuS
 6K4MUfZW8vZ/m1vCRu52c39rE7s0oujsOpntYozPQQlsWB3OaCs32r61PdCaMIgaGvVg0kjLxWb
 oqS4CxIWVqnATYOPOmA==
X-Proofpoint-GUID: 4j1vkc9yspMINmgJ4Wua7H9k8fc5uKir
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062

On 12/9/26 10:53 PM, David Heidelberg wrote:
> On 09/12/2026 15:13, Konrad Dybcio wrote:
>> On 11/25/26 8:38 PM, David Heidelberg wrote:
>>> On 18/09/2026 10:40, Krzysztof Kozlowski wrote:
>>>> On 17/09/2026 12:25, David Heidelberg wrote:
>>
>> [...]
>>
>>> The change would be such as:
>>>
>>>         - description: Xiaomi Mi 8 family
>>>           items:
>>>             - enum:
>>>                 - xiaomi,dipper
>>>                 - xiaomi,equuleus
>>>                 - xiaomi,ursa
>>> -          - const: xiaomi,dipper-common
>>> +          - const: xiaomi,mi8-family
>>>             - const: qcom,sdm845
>>>
>>>
>>> The files like (because the dipper doesn't imply shared base):
>>>
>>> -#include "sdm845-xiaomi-dipper-common.dtsi"
>>> +#include "sdm845-xiaomi-mi8-common.dtsi"
>>>
>>> firmwares would be:
>>>
>>> -       firmware-name = "qcom/sdm845/Xiaomi/dipper/ipa_fws.mbn";
>>> +       firmware-name = "qcom/sdm845/Xiaomi/mi8/ipa_fws.mbn";
>>>
>>> but for specific devices inside dipper/equuleus/ursa.
>>>
>>> Would be that reasonable from your POV?
>>
>> Why do you need to show this lineage in the compatible string in
>> the first place?
> 
> Heya,
> 
> I would say for userspace, e.g. mostly the middle name (e.g. xiaomi,mi8-family) is here to relief userspace from listing 3 codenames for almost identical phones (maybe some fancy fine-tuning of haptics, firmwares interaction etc.)

But one of them has a 3D IR camera, and others don't

What if one of them has a different fancy-tune of haptics, firmware
interaction etc.?

I think it's a pointless exercise to be frank

> The facts:
> 1. all sdm845 using Android codenames (thus introduce one or two different doesn't make that much sense IMHO)
> 2. I would prefer product market names (thou maybe for new generations of devices? but only when it will be enforced for the majority of devices)

I think codenames make more sense for the individual devices. As
stated above, I also think that the family codename is an
attractively-looking tech debt

i.e. I would just expect:

- enum:
    - xiaomi,dipper
    - xiaomi,equuleus
    - xiaomi,ursa
- const: qcom,sdm845

Konrad
