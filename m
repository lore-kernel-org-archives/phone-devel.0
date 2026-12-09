Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825587;
	b=GQll1kJcKM8OhfQx7Ff/wyp0pgPSw/RXTgwJC2kRTY+RPFXj6WH6hZ6uZtEl51DFjjEB
	 XdwTsLWnyoG76b3V0fQq/M9i4dK05LmcyOGnFFv458D08mzPO3pzkq/whUxC90VsjmNNN
	 JNeVylMByvG0Q6a9dt0gnn2AqrN6yapOMPPNQssyWx8z5GSQh82MOUeNMhkzW4BmSWfWk
	 8UXsaEWhBKXRenB1Wf0ydiY4xLzXvVf2OGOgnZTskAc7A1Jk8EWUXK1MK5EbHEtDz5VqO
	 nwPq6Y8kIkYsNYknFfeYXtiAvI+uVwUN/vJrhszY/FtOay8c6pGhg0EVMqQcdw9bqlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=;
	b=p5wLBdHZN8XN/HipLcqSm+73f9r1pnFvge4TupqUdQ7qSHPaHQNYQJHZqBVSY+xNpg/O
	 9QNwFABteJ1TE3wcF0ASkLWilmGA6lE0XptW0UTmfZwzadsHLcp65ZKrAFSLc8QrallCf
	 SjKX758y7k7Ff3Sr9mOO93QlTgsbxkiR97yjqj6DpPfANw0e8HDxwDcCx5G8fLoqt6UqP
	 wfS1psp1iV9xSshV1HoxjI6baUbS1awP+wtVZHJSE+hxq8xxy8TtRRFZo7TQUdHuaTfQX
	 uRj13x7es7X8QJ1QFQxj9ptKiSjBH1PKzNZtsqHQsQNuu/+0ak0vuOVUNWHDOJ+GIng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRoboP7U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5aV2uYF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BC2606A338
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 14:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7BC2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRoboP7U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5aV2uYF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASlbK1101053
	for <phone-devel@vger.kernel.org>; Wed, 9 Dec 2026 14:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=; b=lRoboP7U13uqSHBQ
	mac/heOIVXq/asOiH50qpnysYRs+LLO9ME5O/mTv0R0c+mx2N9iFzwjONG/n6d31
	bEKS66i/LhmoNIp6EbzT6rdZldQgJNFqwjwYE74ExQD2nvRITictNsl0mLecaxwo
	ZW/qBQ8xcBuX7wozSdUk+k+Njxydp8nYm9ga3hgtRjifc2tN27utz2vQ/Y1R6AWU
	xNNcRYw395EgtKYP4ETm+oOpY2y8tnMGQmWYC/3FzSn1u2VKIvz67JD1YKcBWyWe
	1qr7vhADyfqSH4GT8n851QSiBq524cujQvkzAu0nVi6wmDIGzw6OOuQRP1SfXoKq
	fa1Jqw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh93s2h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 14:13:05 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-73a1cf1638fso22946137.1
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 06:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825585; x=1797430385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=;
        b=N5aV2uYFgarnQeQdLSdhLaXcULZUu6i2CqGUxT3IG8ReXic5E/Tgr2pvc9u/Q3xVIC
         EEIycRJw6Zkn40DNru3S3ISUtVfjCNRnubNs4xXrsSRvmJnuSq46owELis4Oo37Jz635
         Pp5+GT1dmJ9XA+3BpnWJ3c/EF0gGZAsK5a2lptLY3lwLHhkmjRZ+LNjYlLWx66eyrYIL
         EXIZHaIbLDiUC2fg9MnKmHu9JGEVvaHS56mMlIDMu8FTU6ugIBoey1LWjjvlTNpG9ChE
         zemLLsf70yAQNA7mf3PHUdJNoHfHUvo8Hn603jnRhsM5FZAqG5JMD5y/UT66YaSO/VVm
         fvvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825585; x=1797430385;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=;
        b=NbpOBQreHh+OqaGBR/cYiNLXwnxUwpyUKL/nzgs4u1Ogyz02BpWzcoE25c10Lw90fY
         e3wlK0+GQhqUNKQQ5fa8o7niPG7l0wEKZ0tdFjcx09hdMthGBTxQfvGSquXO5VGEg2bV
         pvvGUndlQmF4iFai5LnD0o2ojJW+f0UVQ0/WPlJEt0eLSmloiRhAv6kULQGjuJ7QrdfP
         QMFpK9YrhBrexYc6dFK5Lo8riB3wxWM6dNjkFXblQ7zH63V8EzXS/1oq1cxg+Zr4eRL6
         hRoDUiTAGLSaT4Nrr4FicqasXH1XD8iYrdpj8GG1Dz9aNW6vKjDZ2f6u6imrC1pS10ZG
         L5UQ==
X-Forwarded-Encrypted: i=1; AL+hErFfOq9G0vKgr8CoAWmnMv/TdHLx5+O6IkhfoOdFIKTOlLmHfMHR/7IRbD+Q2enqCdL/de9qKDEeiAIK5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYA0PAMefLF2qN2OAnfEjvW9sM3nq/OGjUj7iBdrSBY3zvDZyk
	VFvsZ1JUOhLRz9QCm61M/cqkmIiMoKol279ibIde/l3zJkDewqTtVQb8Sih4ibuYLQSxPDtBEBf
	3t+Eu86gU7jfrsjbFzehscL22bVgWxgq2+Dq9PprqG/NU0khrIMNkkT2BzdVTaHnF3Q==
X-Gm-Gg: AZFdTZd20VDBNfKQQFb42S4JNXR3F2QdrZIzeAuh1UOhV2C2+F/DGg7W85B0SGgjwLO
	fR7qBU894krPMdnjnx25PHSH9EeDvaLl5t34Ci0dj0QCJPQAlECVMvmOG75QD1HlUu77AF0IASy
	4NX+V8j8mCHe2dx24f8V1rCMLgaA5lC1wPp8DTTnFmeDOfMXa2VWxk0nspnWaOo89HCzFXgb7by
	zYF8cXawoeAvrdMqGOMWL4WyZ/eXClSxhYSqRI+8NiuFuoqNY1WoXTaF5OHP6gr0WIIyKFFNKln
	QwqXb1JPl2ygKIXBcRRceD+l5Bn+Rm+fwrMDeLC9q/VdL7eyfu42G/p/adGge1f2vzQ52dxFoEO
	EFy5gii2FtjOkFdk/BFCwVj+rDPYnqiuQkp1yZU3Qx7ZPwL3Z6KFVsjvyu2jjx/odOFJ/yQ==
X-Received: by 2002:a67:f0d5:0:b0:7db:228f:226b with SMTP id ada2fe7eead31-7db4ff2cf25mr493903137.1.1796825584861;
        Wed, 09 Dec 2026 06:13:04 -0800 (PST)
X-Received: by 2002:a67:f0d5:0:b0:7db:228f:226b with SMTP id ada2fe7eead31-7db4ff2cf25mr493865137.1.1796825584276;
        Wed, 09 Dec 2026 06:13:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665ea77sm727770a12.23.2026.12.09.06.13.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:13:03 -0800 (PST)
Message-ID: <59ee0ea9-64ce-4cd5-8fc6-83557aaeaba2@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:13:01 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b1961f1 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=-VnlOF3B9i587MYnH4UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX0J1L37zJHqni
 luGgPi91SFPHAVZQdG0uJtvX6+aSX07+iix8f5KZaeyHx1ztllLVPhXacGlNmAjBWG68wFZGKq/
 eKUfU3NRC9C+A60SunnN4JR574hyQbhs4EccU5yY6hpND2I6G+xlYn52H4YcXhiTnlR3HNyNYuC
 IE29tiykQssQcfOl2EACFW9oPVOHpfqIN/uuQonMSKAof5+6Cxii0Q0u2jgXJDDGaWrVi4e2Nfc
 LsMY7tjDVTTXtwHfffDI0KQLC576Lkhc4OSEJTzCW0BNJmZVVyaf0u2bkrcXwzSSVeIY+sJC3OQ
 81QtpBn8H8d8Y/S3AarPT1aMafdIB6P4rjME+qfH/rMD5m0wvMzeW3Q+NvpEv20aTlU1CKDi51D
 elnKedRtUXdR+EpZ5PxpL9vCw4TYsrwv9Ws8Dcsi/qJvwJgpgsGf94x4l5OXtFkL196HzatZ59o
 VVCgmpoxtRgHpBhzg7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX3hRmvIeaEtsT
 BkX/GNILsvsnXJHs5inRXdA2YvbPLlnfaWt4zqYWulfZJl3Qwn2P/VZWGD2dCHotDWmEaBE0w7S
 eQVJZYRCZ+eChjK6Y0AVek/578T/mww=
X-Proofpoint-ORIG-GUID: -PiZpQBt-ssZVboDd5CHLAnF24vBNuYn
X-Proofpoint-GUID: -PiZpQBt-ssZVboDd5CHLAnF24vBNuYn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053

On 11/25/26 8:38 PM, David Heidelberg wrote:
> On 18/09/2026 10:40, Krzysztof Kozlowski wrote:
>> On 17/09/2026 12:25, David Heidelberg wrote:

[...]

> The change would be such as:
> 
>        - description: Xiaomi Mi 8 family
>          items:
>            - enum:
>                - xiaomi,dipper
>                - xiaomi,equuleus
>                - xiaomi,ursa
> -          - const: xiaomi,dipper-common
> +          - const: xiaomi,mi8-family
>            - const: qcom,sdm845
> 
> 
> The files like (because the dipper doesn't imply shared base):
> 
> -#include "sdm845-xiaomi-dipper-common.dtsi"
> +#include "sdm845-xiaomi-mi8-common.dtsi"
> 
> firmwares would be:
> 
> -       firmware-name = "qcom/sdm845/Xiaomi/dipper/ipa_fws.mbn";
> +       firmware-name = "qcom/sdm845/Xiaomi/mi8/ipa_fws.mbn";
> 
> but for specific devices inside dipper/equuleus/ursa.
> 
> Would be that reasonable from your POV?

Why do you need to show this lineage in the compatible string in
the first place?

Konrad
