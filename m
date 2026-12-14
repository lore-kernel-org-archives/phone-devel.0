Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246226;
	b=EA6Id7Zr26yFieSKilHl0Il951bk9IZO+xCfLS+1XUNHLfDp4VNSvGebdHk9TDTPhMTi
	 w77bgpwjVqloeH00LZOKj7yKmovMtHT5v/Rq5WsG2ULt8qgsIHzcweu7ijr7larOtrewq
	 26DRUorPW6by3o5S1yp16CRKsVzN8EEkm+jaqM6aF+I45oWddHtgcBR4zqH1Bl+EE/2sC
	 F/KN1f4yBYGLycD3zqzJrgPF8ECBPIRttgpeBf6K9QSSkn83PBQY1ZRotFD6hf7C1oWVB
	 KCAZi7804iv3IejEtCiqBojz6S72K/AeqYqCQtP4pl1e/LGzMlA8Pz33Ff6nf3jZiIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
	b=uurmSgaPdlNZGIT+zv/VrPvEQ2Up+DPAL/a4pstMPCyVFfaGhWyrG6NDEX9FNFaJdJb8
	 giayP+7V8H7kRmriuyv3cxrmA5x/9irYn/HFt+FSaRFNpiUzrnuWZr4cHrEbUril/M4SH
	 Qz2Sf4/6lLYhF3Td3I7WaUv4FeCePh/LRDf9sdxDY/N9ft5JLt/QQUadEAE8tlq7OqkFv
	 aXb1KEyb2gvZml/Ic+wXw0re41XkJrLj/xi0WeriwCGT4KEH/PYcoFMNmZ02iL0IvPziL
	 v4zAEG9dmLqvM0XERo0FTJf7sSFc9wegZW5HsvNjeEEcqHZo53x28q3V76ZkdCkX6Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9kc2Dd3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cB/s3aZ6";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44658606A336
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 11:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44658606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9kc2Dd3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cB/s3aZ6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh7UB1510071
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 11:03:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=; b=N9kc2Dd3KLeVwgdy
	MQs5m6oNY2Le9Xz83v6sV3x7Lp7c0kV3UW0uLpdUc3dKjIXdHTLARd9nT0xe+VDC
	LrFlwnZIItqFv1kO5qj7p6CmHQJRfbo5c3Wl1c2cCA92oC/b/rCT2gishWTv0ODg
	zIgmEejMfv4WEATF1wZQ43uxDR8rLtY6Lcx8MePBm8CnLlUWpJYYUc9IPMa1dcY0
	dKn9MizTUdv9CpETTMAmA0JwvG+exKxyCWA+pWaw9LJTtM6BQ5LT0cUV/TS/Dj4L
	7fX51NPH0TbcMcmRDdw/GaYKcABzByofH1n1PupQFWZrjvDKvpqfitxHS6aOZ/33
	AxlSrg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje9887uy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 11:03:45 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db0636d859so115697137.3
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 03:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246224; x=1797851024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
        b=cB/s3aZ6hd1WOKrxm4/0m0tPRBNrygHcNLPD5not82ZKDmaocYlK98pDXWVuU6OC8x
         sQJcOfkKynGCIwky+o00UgCJc2pIxrlTxnYDS8cc/j8HJOADrWMCUlS6q06TPGZ8pW7P
         1aoE1t5WDxMuO2SI3uxEWEOGSfEvyOq/lMlhT6fbwdhzNGuQYpeHFajtMTS80BSjCtJa
         3Nxic8qD4V6Y5mwlQzfvFpxsmII/E5m0A6zVWQm4MP2QMEqTtVNM9l/T4mzSiNuXJnAI
         7COvyv528nwSnL8wKMq0sX6h4QjF+aiAHWUVS8u1QB+buOX6bFfJti/xDJK1Cd5ygCP0
         aJxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246224; x=1797851024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
        b=GUDAwXnayr+FTQHJVwgWh3quGitQAWE6RvYxnr81h4cAN5TqJ/C49xNY/bKdBEDp21
         DEUvqfxoiTdLJENbH37abmpTrh9K7MdN4KzKUuN3rCPn99F7hREN9pO6DE6CXlW7K/P6
         ZFsRqQwspPsIF+ho9ahzD2eM5R0a11n3w6R1XttvC5D16OkIvlW2YRviTx21fWLIe9wm
         u5OvacbKADKLa6VxCejcYlnNhLjQXS6fbWLNNIJAfzkmHUTdKe1Zd125XYVoa6GriH38
         dHsBN+dr9SMa7yqhBWsNOtiiE9L25/cxTc3YMYcFyXwPdMhmjoRfL63NJRQo1WmZw9lm
         afUw==
X-Forwarded-Encrypted: i=1; AL+hErET3F1FF7pMAkYlAD1rSIB/9osETshz47xR4UkydHbM84RaA4m61jEPWWj9yGDN8qPdOJeXkEHZyy9Kww==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFsWsvU3lKpwwEk0Ls8Fe9TndEXYwkqCgTuwkqvODDKAeEZWuG
	KMJvb3bywFfGK+6IwQ90AK9a/tmixQV6QOoHjyIdUUB+OM4OQBbfX2no7nLuXqh+mE2p3m0ETpk
	zA1dmKcbEDxC0W1qg0bNgDeb+rev7sZnAur4Z64pOzOiO1+cSt9lk8KnO5FABegouQg==
X-Gm-Gg: AZFdTZfRsnRMIVV0LEzWT1FvIWdHJkNo9R72YKWUhb2ZFak5q3Sl8Ha0JFFDFnxVsVD
	h2HI+JsZnC/B/EbZHO+p/37Q5tKgOJIhqkxpQyIOh4LSw2sQi87UXwRqqBB4NBxphygBVthrut4
	yiHtkSbUU3LjSZcDXfidNBc0GueHhnmMjSkW5TGUMUNZKfim4tBFa2t9gsT0CwpjFE6tMPHt3QN
	4uUBnGouZDSwVWdFp+mi72iROO1kDvnsBQr4T9mb3kq36j304Q/rl2Y6emTsW0RyYo885NLJ4a4
	pLNY8kHDT4GyT3IMVdQoN63bHPr9SOl7T5PCqZaL5C9a6EoHSIu9vjibzhEGFPd4nEKDyoc1Ecj
	UC/JScWnuwwVa56IdJk+WxewvLMfkBKZJ76rxNt3NYqqE/0DZdu0HrVD1z3ymiogby49fMO4=
X-Received: by 2002:a05:6122:8705:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f17c9f852bmr3662372e0c.4.1797246223965;
        Mon, 14 Dec 2026 03:03:43 -0800 (PST)
X-Received: by 2002:a05:6122:8705:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f17c9f852bmr3662359e0c.4.1797246223606;
        Mon, 14 Dec 2026 03:03:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681413sm162936566b.12.2026.12.14.03.03.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:03:42 -0800 (PST)
Message-ID: <fa4ee6b0-8da6-4b24-80b4-a0185fe1291d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:03:39 +0100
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
Subject: Re: [PATCH v4 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephen Boyd <swboyd@chromium.org>, Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        stable@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
 <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fcd11 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Uc7zbK68glLzCzRwQ7AA:9
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-GUID: 0hRlwF20Ol1nbM_XzEK0vo_5eTFaCi1f
X-Proofpoint-ORIG-GUID: 0hRlwF20Ol1nbM_XzEK0vo_5eTFaCi1f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXzuKsy4sEY1u8
 GR7gE95J6QwZqqVpDV1XoWjhHAfphNRvdRGyoO7YHZAJwejXQYwpcejVx8N0GOADD/rn9tWd+Mo
 7x+RgR2t12Z2FSldukBU6Tvcip+qHnwa/N3AbXxNgspbOOjuSmGMQMHoOgsnx+GcnCx9zGQ0C0J
 D+vQNn5jpLSYGsxxmQZB4+EIM9qL16IgfjwAmUG/AqHYzEMlI6RFdNACmUMSCvtnKLFFGEPhqtD
 8B2cxeEdm8EhtHE+99mmhDr3hnBSyDvQS7le/SjJ1MvLpJAAbt/oBvJ8u9fsDehUQGmgZ2DwXc2
 aicoYLrTNEfbACDUjtvH+KyLQnuHEKCaaS5WsRUOkcSS5T9lGfaoBYea5ytLsa9RSN58GfDiP4U
 wDd2ZC+Wi/JuPJv7ql9ACh5ltb5ap7ewZmx5UadkC1FsKOyoyrDWVUuAyFq44kc38ApLMhCQmXb
 pdcdlJVL9ngxvoCkF+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX2IC0ItKteNo3
 7z8rui+r5yLopYOtsTtaZHS67kfvAlYWp183xNsp8tTrMmzspeA8zlKGeO/FXEm2X3mR8CozmdK
 eNdnIMeVtUHocjiH/LjU+EGopY+elS8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140043

On 12/11/26 5:48 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroks@mainlining.org>
> 
> Add SC7180 CDSP peripheral authentication service. It is fully
> compatible with the one found in SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
