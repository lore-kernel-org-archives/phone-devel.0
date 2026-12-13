Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170706;
	b=ENSZVudm0TVoam6dLA2Wb8YuLLqfYqaee5LonwSxnUBnLeYLb7oq3fAPndXLkmVNJuZy
	 t6UlqzNtQeaxtkvVL/jX5bXKZmk2ESgw8NLZpzAJU1Z+SVJX/vSf+4Jc1enF12w+tulXe
	 YrbOCwKgd1bEP6xw6HLEqU2xtNcAX7MTlo34PsRvCkIQ9GCW4BjWbQ8SK1tTs+SZNkcBJ
	 VT4wYv/mhm+f5sm1Zq1U0MVBFZG7kTH+jRf3EVi+Qwp72ZTlTW10bvAkg4zr4waoZSQJL
	 aJb64v/cXHGB8fmo8lAMB8R3oel2d/xbYzvjKMX6EaT9HWkhnQhNctQHngiMoontjJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
	b=hhh+op4BO2FYzeGKBvUBmWe8Pqio4k8wWeKQfFtZM1JT1mHPS4b0ORJGRyzLheWfuIYV
	 K9LX16brWBcPPUSBHs3yybFUFYtAusIKlbabHjxGEOgpVcQznwTQoqxVGZTv++JUEES8K
	 fbAz2YEJOsFCLltrjc8FC6IlpuClJ4DEciwUx/RdsDAXxFxNrvatnvhaYRxufeBPL6Mmb
	 7JRgZpM4cNv8UztkT6DinzyYOOa4ki602gSU/NuOAMNuZGl4Mjz8G2668AQBvrGeK5W1w
	 EhCKsyyjKlDW64u/EoF5JhpD9pLaePtGy0GS9HcMbfEgH7My5HN/29kWYMmjDCskPUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU5FrwkO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WujZBGrg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D089606A32C
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 14:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D089606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU5FrwkO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WujZBGrg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDDqNWG829608
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 14:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=; b=OU5FrwkOyQIAkOSm
	VW3pawCePlpX3FuGj4ZLiM4RgYse5wOSHLexpH0Suz/i+xXuLN3lZX28vmRdEL+N
	NUPQ15LF8HgXsQ1J886chWQp+WtZTg5P2U6tmb3VU1v7jpEurk505ysvP3PdchKH
	sfVZEOwCo8DGBmkx97r0M7X+T/MGu265I51VPw8A+PHUzGDbJ2ZXUOZdZu4I7G0B
	CnGfvSVd6DAk2JtzCQt6q6cizXIJtj2gjrJEDjoZP1QB67OGsFV+zJVm3zWBVHzr
	du1ZwOvSbzLpn6iY1wHNifscyqbNvp4dvJuaGegSDsrOuvVjmdFvBAiibwAfYLC5
	UjE/zQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhaudp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 14:05:04 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b55745994eso1466137a91.0
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 06:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797170703; x=1797775503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
        b=WujZBGrgrOeE5tKGGMLl3c7NTui6aocwVIhbaji3N89xDeM8XoIriqovWfxCraOkMm
         v/BqnLuZGeMlVhjIJ5ZT5pTFewzEbGnvznnCBHGUJQQZQqOLVNAAopexsz1lehV/VFw7
         cLkiDAnDeNXdVaPSJgAHnfh0LYjeHq7y95n4FHIuBlHTEqCA6tOWaRqrKLPmyJ8OTHau
         /1DlRagRrSAuns1wLlvkveW7DPuI6/QUgNJKhNy83PSgOhp9wGHdxutQfX+hpSR55FLt
         zjgIrcBscAbinfrL5Rnc1BugtP5f/FnnIP7XqMLPFMYz4cv7hde848e613JxAvTzsJPx
         yEMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170703; x=1797775503;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
        b=vjj6ZVlQXmMyXN4Mb2+P4kvhnWKSxThXYJo1GZW98hXVDvuk850+w3fuBA+BKl02Zh
         dT1JwYKIQ+Beoh2Yf0KzrNlx2tXP1fgscSBeBVgn49s2s1LYD6Q5C8UX0eCbE+tA30jc
         69II3IVYtZMAzvm3ISTd26ZbeniMvyrxTsOBTXzehwHfcRhlyl73QJNUmSqzlR48sTL9
         1X2vLRUuTsQ9K/zo5MM0SfpuOogy7Wwz47Un9izEOsRqhDIOxacprNQDTH2KiYN2eDCf
         9MGcZATiqL1lORbBzR/2k2fw7DEv2ihahFfcVNrZpt2d9gXN28nc2rcTvwO9F5ogEd7F
         72pA==
X-Forwarded-Encrypted: i=1; AL+hErEw2AjqL+EmDZs2wc/nt4CBK7xre4nU9BdXt4K6SO57/pdKq46FUvLDHKkRFObDxPuuCd/wCK/Pb7ev9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVEBxcXPGcMB9MJKYAZF0r9IXNyQgefmECbqyLUcCPpWtie9OY
	wAwewzkuYMqisiTnFRcIXUscgrO1ezZNvG7kzeYSgko5FnlOLjvcogLNMGAKwR2/ytfO5XHHTya
	qNQap1DKljwDl7WyDDzzmRSQvkFBT7zQX0wSuG4ogpuoUYMyJQNNMzl/+feoytBpz+g==
X-Gm-Gg: AZFdTZdVEvPQ0T6eUZzuiM6LSfbXVxan5tvmyMY/4Vq2S5qhqCNTJYOdIOuvG9+BpzS
	Gm9TXPnw/5zxMOBkoNsqjGeePCxLY4udUDCyYKgchoBzP2ZgzYpAKjtUPxwIFbUsdaVQ/GHIfC1
	ogKW/BsPb5uYzNrjnHUHPyikEi8WMGC19aaazlDyghx/A6JtaucZoh/ymAghkf1TfEjBJD46ubW
	Ywja5tH7D/pqQPKD1PA6gYMOJhbJtndM56eVTJRhw0ocrvABAD2lOPuPLrMfRXN4Sjm3geWeIfs
	HaBvdjFVQ+4fU5ad/cHEu3Qpto4r+7oandIDr1usPxg+fmsxy0ixv8j3RBeT1aETcYRyDZjMuW7
	aKdMTwjO8wyJ6GGG967khd7RtvQjWVYmr51HsHQXHDe90SuSbDS0vooN5kIhe4uzU7IC3sscaee
	v7gFpi5gCC62d/JIvP
X-Received: by 2002:a17:90b:528e:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b8dd7821b3mr2639313a91.28.1797170703200;
        Sun, 13 Dec 2026 06:05:03 -0800 (PST)
X-Received: by 2002:a17:90b:528e:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b8dd7821b3mr2639293a91.28.1797170702723;
        Sun, 13 Dec 2026 06:05:02 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm7225011a91.3.2026.12.13.06.04.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:05:02 -0800 (PST)
Message-ID: <0b7991b8-cfb0-4c90-8cb1-65c4b379bcb5@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 22:04:56 +0800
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
Subject: Re: [PATCH] dt-bindings: cpufreq: mediatek-hw: Allow three
 performance domains
To: venkat.yadlapati@yahoo.com, "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Hector Yuan <hector.yuan@mediatek.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NCBTYWx0ZWRfX0RMU+ut+84KU
 Iau0iLVnU0reqKyTNAFPo1nzS+3cw2BZwM1NLBmc5wc6vN+tChjqROtZSnw57YyvO9aAwLf55H4
 zZVry4AUnsUizqucpMak0CkLMv+UsFsDvUTX1aTU6QMQZNjWqQWBLEY435HwMIhBH5rjfQ7UkQs
 RtsnKTnz9j7IhA+4prso10bVUFMmlUHgRTo0HMc7gfJVtn4d0LLU7vxBSJpXCkU0Vl+vnSVMwJf
 7As00sQgDskYEwoYsXwEj2H+5F5YEB04riObnI2UPDdTYPT/HrIatHwkPHw1Zf3luACf3eTj61a
 SxW9NyUYZ308WNewjINHWUp9sgzWgpXBqO5zfP9kzsY/MPADqaiPh3Hdy+iVaVm5K6jBSQqq1ca
 7URS6oTQJylw28DarHuyCnYv+Z8ZU8N2Fm5Gwre7t86yy5uggcor6GUPqATWi3xzBn1X5rWHYXN
 pNvoXPsF4bD0EGg+XAA==
X-Proofpoint-GUID: BJxq7poztLnQzZ2KZcMniqYYbVxT9Bto
X-Proofpoint-ORIG-GUID: BJxq7poztLnQzZ2KZcMniqYYbVxT9Bto
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1ea610 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=CjxXgO3LAAAA:8 a=z_KsGiDwOmaPx3t-o38A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NCBTYWx0ZWRfXyr5W4Fv3hCFA
 RHe8v6AJP5G8dSOdTH9CfdT8YY9miq/QsMwUEeQN7d4i7+HanWFM08YeejQ2SBYPhxgcKTWzm2a
 dySmzak4B7WH1786eZnJhop/7Fy30zs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130054

On 12/13/2026 4:33 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> own register range in the CPUFREQ hardware.
> 
> Raise the maximum number of register ranges to three.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>   Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> index d0aecde2b89b..3cb32c1a84b8 100644
> --- a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> +++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> @@ -20,7 +20,7 @@ properties:
>   
>     reg:
>       minItems: 1
> -    maxItems: 2
> +    maxItems: 3

Sashiko's comment on the compatible makes sense to me; could you
please take a look?

https://sashiko.dev/#/patchset/20261213-aries-cpufreq-v1-1-301f6418863a%40yahoo.com


>       description:
>         Addresses and sizes for the memory of the HW bases in
>         each frequency domain. Each entry corresponds to
> 
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261213-aries-cpufreq-f682ba45381c
> 
> Best regards,
> --
> Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
