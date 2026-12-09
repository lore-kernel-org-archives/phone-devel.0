Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803684;
	b=IUwlDllKsGbcPwicmxgBkBUPSQgq7YWO2GPwQpnJwQtRyqE18rjG707RiIEOsNNoysdQ
	 1OgGAFxyXRHaQYnnz/tZ3JzNOZGt/qISqJHVIs99tBktSkQyau+0RVhGEN+9Y1TveOFKz
	 YSa2L0S9+lDU61c4ndwszRKiMzT16SzkKQIRR2T3k/Gj9/Uxmf4yVpvGUin04jOycEuun
	 btQEvYWRnjJd/IVo5bPEaaN5YW1u1jElnT11x/VDgZRJ52g54j3V9WMzxuAlapWH1UFkW
	 ujCkrFMvIkoZLZIIVkC0hoL68BEVkPCXrV9PPoTlv0HiknSg/MYEoQCNFq47gsBKr1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=;
	b=y0DusiTB3qItSNKRXaX6IwKIEMddT/yLnWX2xxtrixsb0tLwLriYo8GCRQIDE3PCaN9Q
	 6xF8x/nDhOkXKCewf62esl2PDo0yFFL5pfQ4qQ8kCiMGkvoIt2IO3UplzZ0Y8MAADfCtd
	 ng81fEvp5OiHUo3GKYh997h1Q4f71QdjgOWMQ3Il1m85rWwk1Iwf1xD4TZKRqz2+1XKAc
	 E6EyhOKJIesKglqOslt7UcVFTJocE8yqaEY8WJ03Lh87I9YEyurE3ZSbWbFqVZFMSnmHg
	 cKyYo0ehYq4z+dQO6AeNK1/jGA58mb0kUJWm07b+p0iw7ymf/Q4TaVbthZO5F4nn1qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3C+Q+My;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtwfBTTu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBE6606A334
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 08:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BBE6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3C+Q+My;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtwfBTTu
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a1dK1929196
	for <phone-devel@vger.kernel.org>; Wed, 9 Dec 2026 08:08:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=; b=V3C+Q+MyhjvNSy+x
	UZn4xSdl5dhCpKQyMYaMjDehH5fNDmZiG1CZ544LcA6SW7zWHMvSjZYc5D738SP3
	dpyH5ntoPmTXZZk0AnK1IkgNQ2BusCLUN6lxVHbT+hjMGR/lJwbXVv7w0J6GwdBW
	DYl4OwvdxW6zyxABs9UTnRO4nFXajEyIoREUXEAwkHxEr8d/4YvrxrWwpSB6fkfQ
	PA6Llg6Z0vjePoIPR39UEJqNVK2M98ORIjH6KPuamOCYr87GEb/VdBz+sJBocfcu
	W9QV4VrGng0lv0QOD/NNnlS4EQcIRIvLNfxuz3fycY7jNedZoje67YNdLYUtddSw
	/F+MlA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amg72y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 08:08:02 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so1854091cf.3
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 00:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803681; x=1797408481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=;
        b=RtwfBTTu/wPTrzSS5EZS3G1WRBUa6eJiEscqhMuUP28bRJ8EqbsE0J0RbI5Q+TT/XW
         DQI+0rjWNeCoThFfuPdAGGE3Dt0On6Sxs3K9nQihLuqNKPV/TQJLTv6hK5EGe0cToTh3
         9NsQ6hUDp+n0x+HvFGdzSh+E4puWarmUo1soxaoVSmVmjMVN/B8uSkunJyquLDtVgr4x
         9dOLLObgpwW81xr6plO8NGYK3fUUSl/US3qRdHDxwAKwHCWsiUa++sa6FeyDYGmxKcVo
         DZKydcAWzd0BM52zq6e7GXFNZ7t6WihP+GybNR+axa5emtla2OEBt8QLMf629Sm6Chxf
         weFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803681; x=1797408481;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=;
        b=xXbJKNFd8vMOxvg9sMGclR/5FH1t+7jXewvu0tV6pF8d1rpsngqypz55YxV+GbctJJ
         G+TlbNxfCsslegtqMqWM/oQbRXjAVWWc97RLg1r81GmAZ0ts6PL051ccLIFUIrJT59l0
         +liHe2F0aubf8aFeKkIhz4SLL96NBQjOSU8ymgcp9ZYA0BsMsYIojd6Dq9hNS2Mg3Zta
         n1qlmVATrdDqeBBdNhbyOBkMCJkBNx8gWZKmqThiD2PBy/YnFx66YieFKA1xov3ePIIA
         +W3/yybN/+2aPJ28DiO3CheXUuG5Qs+vXs19cYLeRZ6QiHqyKicgLl/uBFUS8YMn3q5D
         xtrQ==
X-Forwarded-Encrypted: i=1; AL+hErHN0P0YMyofzXAVoXcP01yg4l3NMeN368BHKtqvIxDtzZksRxrWeSdh5xZTrdjnmkiwNo08oJoRuMr1/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z345/k05jg6DQnXgIkf2Hk63c4q03XxOGI/TLLKpM2TwXw0zF
	6WUuauvlEcxuz773cC6qncmGjP0aPLMnBNYQ4baSyEkhgnHAREbqzjY3xOywGAmdmIKDR0A7bDz
	wDYRsPoF6AIstjLxbLax3M0iBaiTGPoBlkCiv8YdQD3aUAm/ISR39LvWjCXZXcSvtUQ==
X-Gm-Gg: AZFdTZcAOyZOXwsKjFfZL92Ak57vWLSqXD/DhOxNVvRnMcstNPnRnHVw/8LFZPhe58y
	oNLf1+TV6IAjQ3pUMZrXiEaxMYN0S0Pcxsx50jjMCFMiruFj2WYpek+RS2+QGnoWKF3uIBo91gb
	hXwajZRffbQRdTgWxn4kubsiINHj6jse3rRTqRHNEM1iS/kuPzgfyRv/4IQpX9J/CdvMA4WQbl0
	76hRknFWapGU5d4f1FQ9Vu8N4WM8BYhRFQ2bVCEziR9NdP1wVwyTZ2oUOG2b1Yr0SZmglg+Clk5
	ag8+bHVKTYz78kFg6vVnCmi6N0EFxC5MU/UvtlBRj7NVmjUSaJb9vDxPIeVL3jcHM/kNlfTm8vG
	FELjaUVrJ0LW0dzSc7dxLye+J5pLzmZzuCILwjv9nqFPn52982Dcq5JMJilryQzfO8xf0PQ==
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr22073551cf.4.1796803681340;
        Wed, 09 Dec 2026 00:08:01 -0800 (PST)
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr22073071cf.4.1796803680673;
        Wed, 09 Dec 2026 00:08:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm56963166b.39.2026.12.09.00.07.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:07:59 -0800 (PST)
Message-ID: <575a9f20-c473-4c34-ade2-55869b61711c@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:07:57 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845-shift-axolotl: Fix battery
 minimum design voltage
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: bcBnT4nGxekoUti3jaqJ8vAMKzp1fdof
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfXwHKs4mHdOz0x
 JLblBXi5cBj2B0QRYN0xMjgqsiKhW/q44i6RQzRaEko2bzSH9ONrNKv9Q8jKTpTMNXL9NHLCTmP
 TS2mp4H0U2o9oYiRdrvM8fhau57gAgvpz/3D+faDqrY5E9S/xdGVWXmEQjlBxwxpIa6qzbdYKlu
 S0nSRCBvWb6mkbxg/GJtiMP3DK8N1Pf2VEtMwJ4J1XMiffjg/iR7KOT+mHhu+RPW50dqzkpnuW2
 TBL9k1vTXNqmL5ApiMj3usNokUCIAg+CuMaUJZ+G8Yqcu0dtrQGDQz9NPOS3/wIESWVCFV+cOzD
 X1Pb4kmWkftJ9dQDXwtfB6bjSITOSreFJ71ek5Hh766mZZtZFXA47TJI54KUW2iGgIwRwcPXi/N
 9C0ogvi/BUItgqrmG5hHnx6SzkWBfvb+OicC3gXQW5js2iGslitZmQT36HKFsDcy0f2M0+Q4BW/
 EmFnBiRFj4axJVDvOSA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b190c62 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DUlCjFTK77gxRkzEdHMA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: bcBnT4nGxekoUti3jaqJ8vAMKzp1fdof
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX+P6aYjbDy7d/
 EjnwvaPPmdE/nugTGO+7I49e8b7QVK6V9XxEznNbZ8BD14sWGHfdArNB+3bjb1eij7bnIjMYovk
 fLmsVZMwlIVEYuM4xse36SKCQVsAqOE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090029

On 12/8/26 12:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The SHIFT6mq (axolotl) downstream battery configuration uses the
> PMI8998 fuel gauge default cutoff voltage of 3.2 V. Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown while substantial charge
> remains.
> 
> Update voltage-min-design-microvolt to 3200000 uV to match Android
> values. In the future, after careful testing and verification, we could
> potentionally go even lower to 3.0 V, but let's play safe to not
> accidentally shorten the battery life.
> 
> Fixes: 45882459159d ("arm64: dts: qcom: sdm845: add device tree for SHIFT6mq")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
