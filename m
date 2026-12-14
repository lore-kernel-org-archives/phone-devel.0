Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239921;
	b=n+1eyWnSskHwceGrOyePGpOfRkbtnX3f37FwpKXRGwyX1wj6Z3uJCzWQGIx5tzBZzg2p
	 7O1ntXHoCVtdLZI0oCneeMoS7ZPX7vp+k5m4txYgaJEN6wz0ECbT+PLEKb/ktzyLE+Imj
	 zJuH4yCR410Sjip5rcYxT6iLYSgviGpB0REfjKAisoBVCB/x9RFCVgEtyZL/rt5QVJIjQ
	 P3nntMShWTmF4ul/aPeK//OUrnIB5pKVMeWEZNJeLRVp9qcMXHeEtcMl7Fy6v2owqu4xx
	 OD2pk4icVqrjnTjHbanH5GCsmk0a1IZNWNv7SlcLx0N7G2v+6J79DJZCI5PG6LQ+B4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=;
	b=t3kskDWr9AGSp00KHAsh95Cd50cWtGoa9RJMz8IGbf9QZu9a82oqW0m4bUOfnPH/HaBc
	 scZpf8J8SA1aCNFF7YcAPdACrMPNRXNntzKoyB2pXlvVApXtRNxZC7qdIeCERRP4RsAoT
	 keZcToaHS/Q/yGd0GkZgn37cuqu6ILj2b4piLIiyKWYT1WAipoD82AkayjQL4UL+Ofb6k
	 Vnr1gXwqL8idgNDeP9WZq1LUuOB7derqLQNsWLjqWf52TXrLKtj1GwC1YTlzgABl4zlLi
	 7xtSvkNs8k+i+o+VyI8QpGSBYuH7SzyFZFHV7QbvofpziKTqPEz8DQtRRaa9n36bfww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1LuXug+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HicB1G/M";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66157606D188
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 09:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66157606D188
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1LuXug+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HicB1G/M
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V7F1681526
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 09:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=; b=L1LuXug+f8nAHcDJ
	wuS0qy8jHgOsOVrz2ch0zb1yge6Ap+mOsQe5DhKjdujB3JYsktIadIFg6tv7gRNV
	pgIYSbWrrWyLLcjD9mU5J3ry6lLlp3IM1IdIzay+NK3eAAO8js/6lw2cFOX6F0Ii
	r/FUjiNSBFm1F2VEF1tOSUJ/GrIK715q0WK7XtN7zK9RZHSpIz9IVNTkvcigzqcW
	9TKBWXJoInPMV6zVodSC3TJiP8LAso9qNWi7jT+Xi6hihTbGgIFyCnV/tFOYs95E
	CJyhMp+kvRdexAiHCRHFhMj6jrkzwMSw8ezgteohVXwzsJPo4CXHxAzh9wH+q+O0
	NstWUg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkw8ek-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 09:18:40 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so10906271cf.0
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 01:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797239920; x=1797844720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=;
        b=HicB1G/MIJm25b2ABV+972ZvZ5x114NDx8B2HjboTta7A3xoNJXQbNaovDIQky6lDr
         ant1bcEhyAh5peGei0o0ci42BQeMxwrq3UZKV05nn40KlatHtmugcU+CdNaHMzvCoAlC
         xazIYxE+NH/4oBxB7g4f+eEUYHd/2IuXZtAIevKmvi/ohNvgsPrWs8MqjVm+CNkVEkfo
         7w8BbRUWNJqLHmsU9CDwBb+qgn9QWiC1EZTgQRYUufZVMOTEXgxBE1M4YJI5L52uPJc2
         feKGP5Q1zq9C3/zqQAe+4osLdD+Gjdgun2mze4ZVquRIhiui8o/LZA1lifTPYLD9p12R
         T9PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239920; x=1797844720;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=;
        b=iIDEkxDZiZvrg9NvqwUWjroxrxV0vyxGhTVZ28UkbAGhQoIuWacTv7HrVqY58/3pQ7
         Gt+k30iVETR+8MqYymBwqcb/ReKnMC1JQKSP6rmHzTJ3ihfnuOYYP4l0ocyQMAMrLmRz
         ZRCCiT7eJg8eYb9n8c2qH0PEH4WvhAYy/HsRrGbSPBdUF1a0Rmn8A2fhfUy1vbZ3WKy4
         h6n33rEegeHpZgb2p/W2/QjhdKAX8Xty2Ic9YAiSxVO/1qnyAVp+KZ3ws8NC7KniE0Hn
         G7LIDwomOqGkpubzpisHw2cJjtxq6+dwIbOR84RRMTZIvxyufuQ/lAzZAaDBFiPt19dL
         rZfQ==
X-Forwarded-Encrypted: i=1; AL+hErH7yN2+yshbu0m0ukG2Jel5+vZv3+EHJrwYWdNJPTHUeKXkvFv8Py++qCYg9ueqGHXER5saNzR1bsU6ag==@vger.kernel.org
X-Gm-Message-State: APuU4Z/rxH+xBlF1qySHTJuskhdGvgKKJWVUsg+pzuFY54iBPDP28ear
	m7OIZH0g3LQIgIwRVZbHbiGhnwOYjd4JRkw7VuP7InY6AykQyCYXjU7fDWf74bEI4RzDNzUu20E
	VvleqlDNAS8Xe0yTnVkcY3tQudmjggr5z5BOcY1IcLeb77/SgX1bUZJeD/VrIog9qFzjFPiR/fA
	==
X-Gm-Gg: AZFdTZdoYRDve2KM4agtWONZU5zYor6SAwx8FSWAUgAjEmN0fIqYxZVGft+GJmZ+FiI
	AsAXsblV2awejOxLf5JuDIi/yv1aJTDECa5MLVPCkpns+RonMByai6c7e7R7oa6NpWXi19rtE2t
	dD61dMSLP+s6xx9cG2RkqhE4U+3nu9ZEi1hsua0nCs8gcskJdfnY5+qhj9wFRMBZxsFf8TVaDTe
	SMQClGmPVe9K3w1DSOnAnXrMbeufZUKWe2qbxBI4/bBPJuLyLRWVz0hWoNPP3JB4T4bcUMGdZxC
	iwR5PBer6UNa6FYUK59at0Pjy9MHIFeQruZzl2UOC1O4xJAL+ORHHAaRNAqjbyioDpApjawKgNN
	DRTpqjy6gDFWw1U7zdGsZ3pRhiRatahL3GAf8RcCOpgMp1XEGvWlw1u1lULZ53MflmY0p6yE=
X-Received: by 2002:a05:622a:8082:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-55eadc4a210mr108329421cf.3.1797239919665;
        Mon, 14 Dec 2026 01:18:39 -0800 (PST)
X-Received: by 2002:a05:622a:8082:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-55eadc4a210mr108329111cf.3.1797239919196;
        Mon, 14 Dec 2026 01:18:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm159064366b.52.2026.12.14.01.18.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:18:38 -0800 (PST)
Message-ID: <96bcc996-e43f-463e-a8fd-b99121bafba4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:18:36 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Enlarge CDSP memory
 region to 9 MiB
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX+M3lDSW5jh8I
 80UFs/C480KOqBR3gzFJ561blRLUidQPm7FOjRLc2qN7n4srtaK8RaSzSjYhipE8bKq6djWoJc1
 3AZxfZAU7XquLNR3RyIqTJplgOSpZzw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX+kmkOP+qrrnU
 j4u1FgMJNoKPbWLN79M/Sre7vEjYGlNMoPQzDo+jwIiwypR5vqNQ2rHLipxa/9IDl6vgdVARKjg
 qeLL09jesZTduxInDkoIiI5l73zb/4m85+HqTSFQPmJlP/1jcCXJuWL2mAA99Zjc5LmQ5ODcTas
 /KWa4Peiw9k84jxdWmjNRGGX1l4lJD0PSSoH10O1qMCS9D7e8Ns5HotS3GGCjMorNENV3W8PGx/
 bx3y8n4Heih3IW5IvqQAgSMuLL5VJvxEPMOMebeZmsxwBmGxy1gnPVcj5v0HJz2Mz+TwrisP5SQ
 HBkl5loSy3VdoAHD4/eSXv+obsa4/WPoV8LM5hIMsoECZFIgmIXuW39qUz9TaYCnXC0nrJ5ox3k
 rZT56xDg4u34nYuzoSTY56DFOvF0G4cuMDfE+iJFdEBqxkY5YXC33FEzHP2AgnXFkW85YHc/3Ig
 JotJIwS4K3cxwrMYw/w==
X-Proofpoint-GUID: crdi0YoI2HtDJsinxDp2mGnS2LbnwYw1
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1fb470 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2i8-H42JEvHh9WZyvNoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: crdi0YoI2HtDJsinxDp2mGnS2LbnwYw1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140036

On 12/13/26 9:36 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The OnePlus 6/6T CDSP firmware (cdsp.mbn) has LOAD segments spanning
> 0x95d00000..0x96600000 (9 MiB), which exceeds the 8 MiB cdsp_mem region
> inherited from sdm845.dtsi and causes CDSP boot to fail with:
> 
>   qcom_q6v5_pas remoteproc-cdsp: segment outside memory range
>   remoteproc remoteproc1: can't start rproc cdsp: -22
> 
> Override cdsp_mem to 9 MiB (0x95d00000..0x96600000) and shift the
> following mba_region (0x96600000), slpi_mem (0x96800000), and spss_mem
> (0x97c00000) regions by 1 MiB to match the downstream OnePlus 6/6T
> reserved-memory layout.
> 
> Fixes: 288ef8a42612 ("arm64: dts: sdm845: add oneplus6/6t devices")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
