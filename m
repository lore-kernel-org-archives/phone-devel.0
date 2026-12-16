Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419567;
	b=PmMZN95Uw++LmLX/O51BIXctk36Ucja9xmtmy+4JovEYjRUki76YekfC+OPPp/fwU4nO
	 KkLuhCBLdpnHqqq6Hm1yixYM0wD7uOiIbIC35fP9KSX+A0S3bS7qLq3JkL+8hZZbpROFD
	 MIbHxBB2EZjz5rcCIS7PqxEMiCnL9ILY4W1Yf9ugK7XcMkmoqO3BlGUCUV+mddi04Ic4u
	 1PGPJkNPqBoVLAgKprDswY2xcNcN0VrGjO++RMJ5jm2Ni0EfgfihOIIVw1GuImIo5pTyh
	 RDERegz7laAcnaaW++/DWLFzXIWhZhkkFO/Dqm6Tw6dSt0nD3CXq4UJywU2U43TjeoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419567;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=;
	b=EEaNT6SlrIv85HmZF/m1kEF5rYKoq9WppItRlcVqisFOpJglFNice7h/I6rzzOudDnib
	 wYNIZbXw97nP/9+K8iVw4x949BxM776hzdsuaa9BxUHReoU7yPsWwndvMnobu0W78WCay
	 6D+IWMDtOX3fHhp4QPAuWI1mw2bLktHd8FxhxqLVi1/ksLTjcrbJzifrckFCQSLs7uova
	 pD172pVyv+nMAWCROtI9hFeFwBTtlx8YZInGkYUuaCTGIrGcrSgVLF0ctT0abZX6zZ0WT
	 rJvImaN/792uRMv9rKykxa5lvMyluLH/oPTKnxdzv+T7dixkLhqMQ5iBxngh1u3Qypg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrYmZC91;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QhZMGC4Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B11A606A320
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B11A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrYmZC91;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QhZMGC4Z
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGB323j1373329
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:12:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=; b=VrYmZC91pamSz7r+
	dOMIcxaz5zRjPUznx0z2SXuu37/kAU1/8P4/DMZDFOyzBMpadtGPkLrpNM3BTkv3
	RlvVL+WDpnA3w8r4gvZkqoDxqI8rBTiGDfneLwrZ2QzY4gb2ElpboGdTNGGH6Inv
	netFkUk1nYThK3JbyJpabFmJ5sveD/yU/U31o4j7tgHwYYONnoQkKEQ4ypOGt9W8
	MKw414ggoIi7UVimk9VyNUkjtaQlZqCSiMoK7fewZUbgpHW7emfGX4bSwrw677bF
	0JQRFxUlqhJJaBPMQ5kI4SRiYVimx6f42acfghkLE2Obl53w7p7FcgC1wdfthcui
	d7PsGQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse701fx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:12:44 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea8072fc6so1334421cf.2
        for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 03:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419564; x=1798024364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=;
        b=QhZMGC4ZPTtUYaOGE+CytbaHizMGxe4coLNXLd8go9XMjNV/gZGPDxz1UL7x7JsFnu
         /ohPFy2wVJtJhjlkqaJAe8CdAhNd2JQ7jF184fNLO16TggVaACLJPk7UNNIE7b/TOEIA
         faWg6HoLXNvbnParU2rMmx/4gTlGUHmeM7KqFmHZ5XX05RoxhyRmCB3qzUEuyMjMl0gC
         8EnOuA6R9NIGDJ2ZIxAUIzfzNCcGGOlK6BP9rSjIZDSVeDgwMmAeXgsA1lw/ZgcwDJcz
         3K2+1No3GCwFI+6eYvPcQ9nM1jB36RRStPuTn+LL5K8CI7y45umCYuDeE2JKBQM9ogYn
         ENWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419564; x=1798024364;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=;
        b=bFw1Bgq/gEWHlGEXm4MEwQjo/VS0AIdkYjLzLybL4pafiiTVUdjM7RG+PFCIdubmEJ
         BQI6s+d4J2XVe0XkQor1SWPeLNxkYO9AcJVb2HbLt0uTQpSNaAnRRPWBYoepeb8hBonL
         kXGW/KpShJ9B6YvDXoTHAp1OvkTa1NgOK1V4TOazCqSjB9X9M/B+F1TP5NHhdnB1UF7/
         G/wjtqm71HEtMIlU7w2yPzIhyGNkCBwf3BKeF0VSj8q6l2xXz2ExOdDoEzQmGjB4xx5H
         Gc+o/UcnyWVonIz2bcQvRdVcZOyQQGEtIInfJ1dUNkzvcZnJpRQC5QUyO0hlX3n/lr+D
         wSWA==
X-Forwarded-Encrypted: i=1; AL+hErHDtAZtYRpgiOvLpLlEb8e1VsdvkLfOmAwj2X3X/hryLyiyZpWQHksClbcU+jIV9+6uqPBu7jTL71E/1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uG9oJKjYTZ1DAKuuPCYNRiP5/gFYhOOmVVRh7A7BWmN/ruVt8DK
	OJbMencJ6RThGG5SG5bx3jpsUkHp8IVlXT3Im6HG/X0hyefAvT6sjXmu09bJn2LPhhh3X6qPrrd
	/Wn5opxUUdDcDvD7ZBr9tePqKB9A7EQQ8OhmB/Ms4SsM79A82KxwTkmOKLBgD7Hfo+Q==
X-Gm-Gg: AZFdTZeiZgkWk2Y715QcZM62bpgChvrELB/qdQZwyV4uuQ2JZib3w1qJQpvsnXZKc5s
	hyP0tog9ou1y+s+ZGRCB08+lykzxt6PpGtMgGa/BLp2QNybMdopLhjfZABcvxBpXlkD7MPKYfS2
	1srCv6mWRL33c/V0kF4CXRjpniunoO/Y5XWHuOQeIW7rQ/7ynK5oWqXV5aihnfsD3aIFkJSiDU2
	/ldDWGCd6o8Hb303Kh/FhE811IhZpY0JYBwioTlo7upkJhFqxyHh3rLjRlUXC+nucNFWXogdgl7
	oK+Jd/0fUYuKEnRLKoKkI58gOCJAxJB7Od1zU/8xlVh9HH55uwV7PLsD40+KkLOylTQvzxc4q/A
	WdL1WckjRHGHbem1O6iFaNkNxNzO2vwbQEQmblXAG3Yexw5x1ghKt/qICqOJ8I/bbwu15Gc66FO
	VjVpvH4w==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44099241cf.0.1797419563459;
        Wed, 16 Dec 2026 03:12:43 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44098931cf.0.1797419563042;
        Wed, 16 Dec 2026 03:12:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm68790666b.49.2026.12.16.03.12.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:12:42 -0800 (PST)
Message-ID: <b7c0dd7e-c5b6-4f66-927d-fd7bdeff23fa@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:12:40 +0100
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
Subject: Re: [PATCH v2 5/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Rename the
 VPH_PWR regulator node
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
 <20261215-upstream-ishtar-dts-fixes-v2-5-a5883c2ebbc4@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-upstream-ishtar-dts-fixes-v2-5-a5883c2ebbc4@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX1SwgAZLVXwsB
 BdaXqiUP1qQLqSQlmuu8bi4Dac3PusmWObs3X8iwZ+PP4V0d50xba5FAUDd6F+whP23GvRpFTu7
 OlGQPYQViRkvjdQjTZH0zpMCxfJghEo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfXwt7XayeN6VLC
 j0myQ5bv74phithvV9TR8DZC8mSwuCeDzFgoG9NOjh/vhq8N8Stpmz6pAinhwLJekVuTtyIyfMu
 biUOMVXGCLmCb+ARtvyLNElX/rNW6pnLZbcuAxPJ4356UJbYtXYGYiI2NCGfJnA8GxPHio3okS3
 zNLZO6CjSNyjPUhHNR+b20Vb2r7bIUr4QIOwj+uWoUEE7kj1OR4eGVQ8XJ8VVvvJ++dInEONhKS
 UTkqYEfiOuYMjlNk4I8op+Fcdnf8bJXNEcZnHQAhmd1EqlwvAngbHRHKw8qJcECz+68kEMZ3Pdw
 ntM4LJh6DFxhD6J7plHfJduipBt53pJI+qZSpki3RiPMtSujpM275UV5STqXQ5wyfOXB/wLYMcg
 9qIuWY8lsXWMZTbyjl8D3ZD0jgeR6+qySLN8IylAK4zXpTcr8BEBlY2imtG7RPc8/UXH54xb6hm
 kVd+YhPEk494MoEJdhQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22722d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=035T6ktG-qQT827C-iwA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 4h-146onvYyEKtEnL5Z1qjhBgMexIY34
X-Proofpoint-GUID: 4h-146onvYyEKtEnL5Z1qjhBgMexIY34
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043

On 12/15/26 6:16 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> Fixed regulator nodes are named regulator-*: rename vph-pwr-regulator
> and move it into place.
> 
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
