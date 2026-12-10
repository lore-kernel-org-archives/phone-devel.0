Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916285;
	b=48tHZENHqqDgheg5xX4Pj3i//rowlx7dil6NDUyiLf/MbsQCCQXmIChucX+Jfe+EZH0W
	 9pPJHQIlg3I87h46TfsSjv2P7FcIAoicKPpcnvepbMdUvc8CuWxaTzcZyvO2woh4FrPyc
	 m1Ea0N9JJSsONnoU2jVqTNXZbq/FGoY1B46Q18K/Z6tr8Gvf5IWYsA1L+Po4b6+iqE06j
	 AYDqODaaz+z/sG7DFnHwtJVJkPkVsaMzfjfIrDcvdzcKftHuSXo1CEwGTz/abz2li8Pcn
	 NThlgduBc43Op/NfyXhvdThAlSA5hXZ8dmNULy3us7yNIqsqToF0ROAJFb6CiY93Ucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=;
	b=B6kX67Qv08Jz3on53qea/trE7Y8Ovg7aXxn8Y5YFiVfBxd7GFNI8YgPkTAyL+C8KGFcA
	 2ua29QAxAmOR6Xu67UaRLdVY8rNxNiOOXIc7DsJNp4ViA8UXof85w+FkGTdQfs1nHS1wY
	 LhGKVxgzSL4zBc3Dc2QKxaD41IeBIPPKGl0LgUCAlcOdTMHCuu5yrBe8s/AJeuGmUk75C
	 YCvAPBBrkzRaZIf0qsWDuM1VCittMFwoVailHy7yt8NzktlIItFrCDJLz9PUOHEq+id6q
	 Z77Lw3vifgMU2AG0Xw5OSq98QkeSyxjGfYBGWW+0c31AvM8f4OukdxzWEEKZ+CM03fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFRDFxw5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=URgEkE32;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF263606A31A
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF263606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFRDFxw5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=URgEkE32
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvL001930540
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:24:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=; b=lFRDFxw55UMBJd82
	c2/lj/+j+3NpSYLjdYllrnbHyICSiWW7AxgtNuldN4Eqx7u0plGiyqP78yPMx0IH
	9nz5Vu3xbR6dOtjUY2pZGH3GaZp//gCxTxM31dkV7hzpayihCxdRkmWD0wEnyHm5
	RA7yU9GFfPheeSw6NNAy5aSsf6haFwV+wZke8qNc2v4rM/UB5mX4iMiIhRcTbNo2
	lXOci/h+/StHrlpg4y5pnTWoMXX50VssKKrTjHxScuzCxk2xvOOy2fJwMjWc1rhl
	OTD3KzcbSus+eDDDd0AXPPOQwqB2CGAtg9RDDkIGaIt6dJLnIMxLq3LYiWYy/Fx2
	EtbJGw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa384b7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:24:43 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so3446141cf.0
        for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 07:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916283; x=1797521083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=;
        b=URgEkE32G2qzJUHNChSvGt8t6DJdeiWxG+O/ggSW/mNRFie4GJ5cPkA/gmW/i5e5/U
         mzLFz+ACwTfc8LsWNo2+PzgGQVT+WSB6fVMXySlZ7WHkyFwxywjVK4rg2/wNJ9y7P1EX
         uiFaY2lNsNbem37XXidzRlrF+LnRrLuNvLzyrk3T9eJSWfi+5CeFEDq2KZBuVsT98KWT
         FPefYIneC2mTpYrhNDCZPZj0pZF3jXLsRfiax0W83g4H0VmuxB18l/0QgJGk2sY4wY1Z
         PBvAQSisZArNSp8Y7X8fphQpcvi2B8DkKRn+44YsbelJCyeps5q4x3hHpoOs0oaRw8+3
         EaPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916283; x=1797521083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=;
        b=LApSwdySJYqzXT7jZ4bnotDokmrSJ8SP+VNzQz2HbmJskN7hJiM4Qoh+YYRKP0837E
         VtAnraYDxNIWU/plSh1yanpcvYUa7WMlfSNsXrC+qxsk6JBgD7I5Yc8irwlcfJcpDl7Q
         DlVeRN5iFiHagGS9OC9McxvOtcA80xD7/piw6mnv33OZIO88QFjVj1IVycAbHSRZZtLp
         uYe7OECE2TVHSGNtBBB2U87sNX/9secMMKS/hnNSg6AcJKzrIFes1eE/BnEI5ImREzmY
         Z3VOnV9wGGtXpd7eC/m9eclzlVMvL9edU2/N+Ehek8d5MjBF1NIcAPRHKGbhuamywADL
         joQA==
X-Forwarded-Encrypted: i=1; AL+hErGPfrwVI8bEvV8DjD47x0mAfjfD90r3ou+5TYDogL+SyVnv8fT9zpQoQijJd1Qq3uZzIzD8e5O1rflP7w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/1xlDhTQjonrJOU+/UGFxzultUVvVIMSMKcnrKiKrKU5AjRLt1
	zT2cDjkTvU+dSGx+Mn7aNxJq+DUIf00PD6WxoGLZHWSG2VijZ/WHJkAPhuO+oFPjPh7VQBFda8N
	fF2ISLiego9equr4uTUVqx8eeXoOJiQlZ09ZmmAl24+WrXQvsicFeUtdfmCODWaIswQ==
X-Gm-Gg: AZFdTZcx25i6T+/FokowlBr3axqvtO/mGdJaNjoRlJmGioxvZahcPzbwTIlFQgN4OjW
	Spc9fnyytgXY9pe2DK1Ys06CPLn1oz9wKm9kPA/r2hgi2tcMvyVN25lYu02KWzgosH20+hc2OMg
	w1ncXZ6YkNzPHisCZ5QcKyjthaeSFjeSeWJqEFJiM1d2xYI9tJ90yCq+7qvBprPEXP6x2mH6/Bg
	hvvJq1KzGafK0CuzNAkIPsNhiQX9NmKe57KIhhczBlxdkiv2jHK7JPrqlaB/TsXG2OVM/sM0Val
	2sIAdzzyK4phQYYAZzyPZoKBVPdwZZ4gI1ReO73Hm4y5pvHCblRGc2OYvu78r71u+/CoFnpeXF7
	UnCzUl9YK07MfLHxlwb1d6P0AqCeOm2n0GRNy5hc77OOIRTuOQKNj2SbPoIsnUnKrHLV+2uw=
X-Received: by 2002:ac8:66cc:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e852dc427mr79362831cf.5.1796916282918;
        Thu, 10 Dec 2026 07:24:42 -0800 (PST)
X-Received: by 2002:ac8:66cc:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e852dc427mr79362461cf.5.1796916282380;
        Thu, 10 Dec 2026 07:24:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597984cbfsm204983766b.1.2026.12.10.07.24.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:24:41 -0800 (PST)
Message-ID: <18909118-1843-445c-946b-b510e94320eb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:24:39 +0100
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
Subject: Re: [PATCH v3 1/7] arm64: dts: qcom: sc7180: set GSI loader
 explicitly
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-1-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-1-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXw9Kl5ES0pksD
 KmEbLwCakO4z+0Yi4c3iC+c46zmGkTmIFDtX0hopqVP03sXl99NaZAGy701f/JSsv6X1GKcq0DU
 qEr9cNmtx+ECx60Hei/4Zwc/ydT0QGSMhmqqehfADUK2ZtJsW87U+UWStMvqYAPiAaHpLkAx6KW
 /3XPDkPZ8e2WNj+SyIN6qbitXqWiWIt1l/Rl81acYWFwLdXaglWi6bwIOwIdqYwCEAg771OsfKV
 f/2+Ms/hTfKCBJEumzi8a+m2HdVj/dGiEBamFosxIlyFRq5F0V25LYTIFh1giyKjkiBs7QBTuAL
 zO3PMkAXW9B3yn7P8ruoOVHuI6V5v+mr0wBOMrLktsHjA3Fs/j3d7mz9iEmP7Zb06vWyeVsl4OW
 UiONpOfoS5MfEWwngPErxVZdP98C/qiBYieO0WVUVnde3QrdBQ19kQp/lozhUxNyVKg0t/wx9kk
 LskSetSPQ0HgSWUYReQ==
X-Proofpoint-ORIG-GUID: hCNeirJV2b3mrmCde_RCQx-fdPUGUY14
X-Proofpoint-GUID: hCNeirJV2b3mrmCde_RCQx-fdPUGUY14
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX1uIDZz2BooQM
 DiOqP7auUNfnTTroMumQKlqjtI4PEoS8yjG/tYvKW6sTnhmrLTSlssCpyEUDrqbXp5Q6G4oLsjN
 nbxYd+WSAVsxMT+t/7PtTW6Mf81/Tbk=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1ac43b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=SYtM5f66DbuRs4mlsX4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> Set GSI loading method explicitly in SC7180 as per the modern binding
> and set the memory region for IPA. Unset the memory region in SKUs where
> IPA is not used.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
