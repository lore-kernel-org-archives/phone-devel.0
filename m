Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303774;
	b=OtsHnLA4wusI7Yy9hV9PMswsXH+ZpoxCYNF3IEHpUSqe2uVJtc3UPLhWSI0lpCLc0w/c
	 VxknY9JyXkfUdXBbEyCdVAWZ1RcoeFDV/g12E/VfdZ7jM2k8rQ51Ue2Uj2znjck6/OcG6
	 M5pRckmtDZH5ypvqZL4SBudKodnB8v4eHBygHC1Hptwx3IX76BrzC1K+ooa38PFOk0vKe
	 +eZk6UcUGvtHTCHDzH9y/CFOUOh0CN7+hrmyLaBiKSyqJgEYp8G4k1RdfYc57e6548lep
	 yLfIk5FjT+jL488ZQDcQU5gSUXifPp6gb+mRoNfbGeC1bjQE0TQiilvnJYSbT+XNIJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=;
	b=1NbZ1H100ZSAXA6aAxbkV1Tv3OuoOlQ/jLj+s7aMgEDnxf+p+4mXi683JDJqGF99TpdV
	 8rARgSuAn52we8HgSbzirw1JhF2rb5hnb1fqfB+aNnrgvMX8m8vfmHq2MnmI72n3CcXgh
	 FzIK+BGu8QIZMeUnQHMt0yz1oTmeAOTgPsKZwVCWo+/aqJGcwG6P8BFZeLabBhPWcqM7w
	 Q/bUDgY30ZvUhrpMxw5c26LgOn+YUdFGztEGsjI04FLclatIikTwE4H9Tuu3KXJXOt/7r
	 pLrS5A5WM1GjhagIJNSLSoVICI7Ls69l7dr/fBZsdWOCLFB8gTez/tiqSEgzjB1+/hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jh2NNrxP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW1s6dIF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530A4606A335
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 13:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530A4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jh2NNrxP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW1s6dIF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AFxsC346106
	for <phone-devel@vger.kernel.org>; Thu, 3 Dec 2026 13:16:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=; b=Jh2NNrxP0pEhHcK0
	JYyJ9Huwt0cXtBTB7B0ef4vrm3YIz2rnDBNDYTmzX24vO0pv9SAVjzUKKxgf2c6q
	jPtuzxwRTv7xFLEnyFwkbFxSvC8hmYpwjuqQBskLIwgq1lnGGG1T8HCYNlbtA8Xb
	11BjDDTPrOuj7n1nIaPPYWkfBPeUBQgv4Zx3r4+e/h5fuj68Aj4gZe9ek3R0L6nW
	XMvPSS0ZN9ZVbURoRCFYjqMdIAA6sQ8uqQEDsy07tG+F9+qkPY3dKNbKxaMMoSPb
	ULGLnB/27ZrI2K3Jxds73i0+vKStnTOeqQ6qAu5cb/qUsJIwTmd5mWy05Bs5TfN2
	dO1Tiw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhtdu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 13:16:13 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2c5352d1eso647265137.3
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 05:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796303771; x=1796908571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=;
        b=WW1s6dIFI9iJkgCo6D/XNTYvogwZEO9S4R/Dl/sWWJiop7dAdrEF/BVxNFi/MElE5N
         BLhz+QnKX0r83bituSDH2s8ZgccCsgKsAY3t0BQXDFRzGZ/vUoYppAJFnHqeRo6DZ4Tu
         c4YdpVAE1tVY9qhBD6bD5uaftVpfRDQKLrQO+v0qqSsEHb8VDqqTt9I1140kwBvEbweB
         xKB5FBxbn90kA3Glwo1Wev9naiGQbAqKsWlEcaoZpIXYtRiM0mWgRFUYXRQuAKIIcy13
         6G/mp59j4eq81eM7Qh6c2EjE/oVMZZI0fwy5XCy9xcno+9jiHsJZVgV6fSq2b1vFK9zN
         sdqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303771; x=1796908571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=;
        b=DO8Ib4tmbebY1wVufmRlPQ6ENVpeDkHGwmJ2Nz4dwK31nHzJKNiyv3z3/YyjGmqPAV
         xw3yoc5OePHur9vCVUvo9ARhu64TRq9Xa6HvW+o7zFPgCKckxexwi9I0B4XSIaaePOed
         0TKot5z/HARwIgBqbms4q+lq5Ks24mkezwuLP+sccSjJmvjoz5kJ26JklZ+8OvJMy7O2
         sxOtMv5KnVmh3tA0Q2O+nxbde1YNDeme7CuvgqLiLrrPtlEWI1KoFwpeoEsbe787/onC
         ddf8aC1HQxZDFYzdAUEEvbcvsaqLo3Pifbv2Pp66qnjHBSzR/mK9RP5Qn7r2HAqONKBT
         fC+g==
X-Forwarded-Encrypted: i=1; AL+hErGyeB7qHTgdpPXl6GrLxAToL68hSSX6UfXrPCLG9N9RoRq9RGefVCZZwJZ46gX332QOUBxNMF8cBcoxnA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+3050zOTagzRU//CCg0u3xlOOaHokxBnYnBEKxkCvGIvFykhtH
	8bd2naTPiZVBKInUkVrAxZvpwt7Xkmwq9JpUDEbdQGPR0kFmkCpQ7QQIujdM6N7aQmmTzbHInAE
	jPme7kpud4dGcENNLbyHQJ4pCoo5kJYh4kjFojxbQUGKLenrJMCWUXXBGetnfgyJKPQ==
X-Gm-Gg: AZFdTZe5fIiu8nq23YSrwWTcYfaY0SS3f+iqTH7OJKPHdCsGwxvkZjeYJQpmjagyrSc
	8pi2kYG9l24lBKi3Nx0jFtqW9Gd3bwdRwcCWb2/jgIEBE3nMMOJRTbTVmoYszpdOm7x2hEu9eDw
	ej9wE3UQim6tzvKmh1ryRFaC19RDvCSVZTWfOQZwSmQrBmEniE3N4KPX8mu8rv5Rb+D9+OV1Gb7
	+Ar7GfTZBo1VhpfwUZ928RuTN4CcUB13Bl8+1eyLQWqpTamx2nFzfqPrCvDdJcZJocqv/BOffKr
	iqL4j+7s5phGuh0qNMDUsZWrfUFQSYJ9d9o2pUzN3hCuno0lBEsqKcx1uxm+GUDboKl+T9d/wdJ
	2kqY/D88SILqmspArUZvUZj1tU9Vkfm4c0ri2fg4NQwz/eTsVUZS0DtMY0Rh4dYtC1Tz6VQ==
X-Received: by 2002:a05:6122:5312:b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5f00faf29eamr1157828e0c.3.1796303771312;
        Thu, 03 Dec 2026 05:16:11 -0800 (PST)
X-Received: by 2002:a05:6122:5312:b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5f00faf29eamr1157775e0c.3.1796303770816;
        Thu, 03 Dec 2026 05:16:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfeda1sm1532982466b.6.2026.12.03.05.16.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:16:10 -0800 (PST)
Message-ID: <a25c4165-30a7-4d47-b366-de34515eacef@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:16:07 +0100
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
Subject: Re: [PATCH v3 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261116-modemsmem-v3-0-24ebc7ed6eb9@ixit.cz>
 <20261116-modemsmem-v3-2-24ebc7ed6eb9@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-modemsmem-v3-2-24ebc7ed6eb9@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfX/xVtnvpJA9rt
 mbTDBTNfdnE77pdhCe8ivsdQtYaqgHNSWJZwFoiOjMzvvYo3S1E776SVUBBSbVo6n0/RFmbXGIV
 jm17sCP1BAylOmLD5gtzRe+r99IpnEWZxf3NprAhl3px3epNbWgNaNRY9DLqR9Eo5zQlKNq0crh
 xH6G50MJQBRrR7L1g9Iyl6DPKD9TdtaCniyNb8tZ47573WDdftgdWO2ZgL2FGVL0/UkRLbi2eu8
 jkJ33+Ks4elNttlHdz9eh+588d+1stoTDQSRG8nlOY+4JDmUy50vj6qhKSYTBfy/OlzziNltC3h
 JfsgnOuJA92WHx1LVtRG+DIri0FvuM7vfZ25wSI+dPQ1cEiGTuhnJqgsmFqp+z/YlYNpH6j9AoE
 JMIz6ANV3ige8JpZiHfafh4LkSZkYGFWFBlPVlGgwmE6wyWUSJXaYfb7hC218F7x5q75g5k81br
 X/K2BNVbsP5IOgCPa8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfX7wZ0H4Tlt8Ja
 5vnESWfcGkj6JvyAozHE7wl7cucqdgXpqK0AyhRca1CsTlXJrur+sE+GrA5JU1WaRt+C+QjXT1y
 YaHjJUWxf5jIsBNeXoJc7lk8Iw1Fjy8=
X-Proofpoint-GUID: 7Gm60IoyEPSyYmIeWfPaexhcGsT93yQp
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b116b9d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=g9o63O9Tno6azJZ3u-EA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: 7Gm60IoyEPSyYmIeWfPaexhcGsT93yQp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030052

On 11/16/26 4:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
> reads the SoC platform type, subtype and revision from the first
> vendor-reserved SMEM item (item 134) when it boots, and refuses to
> come up unless the application processor has filled it in.

[...]


> +static int q6v5_socinfo_publish(struct q6v5 *qproc)
> +{
> +	struct modem_smem_info *info;
> +	struct socinfo *socinfo;
> +	u32 plat_ver;
> +	int ret;
> +
> +	socinfo = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_HW_SW_BUILD_ID, NULL);
> +	if (IS_ERR(socinfo))
> +		return dev_err_probe(qproc->dev, PTR_ERR(socinfo),
> +				     "could not get socinfo\n");

Sashiko explains why dev_err_probe is a bad choice here

> +
> +	/* hw_plat_subtype was added in socinfo format 0.6 */
> +	if (le32_to_cpu(socinfo->fmt) < SOCINFO_VERSION(0, 6))
> +		return dev_err_probe(qproc->dev, -EOPNOTSUPP,
> +				     "socinfo format too old\n");
> +
> +	/* -EEXIST: the item survived an earlier boot */
> +	ret = qcom_smem_alloc(QCOM_SMEM_HOST_ANY, SMEM_ID_VENDOR0, sizeof(*info));
> +	if (ret && ret != -EEXIST)
> +		return dev_err_probe(qproc->dev, ret,
> +				     "could not allocate modem smem\n");
> +
> +	info = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_ID_VENDOR0, NULL);
> +	if (IS_ERR(info))
> +		return dev_err_probe(qproc->dev, PTR_ERR(info),
> +				     "could not get modem smem\n");

We really need a size-check here.

> +
> +	plat_ver = le32_to_cpu(socinfo->plat_ver);
> +
> +	/* modem_flag, efs_magic and ftm_magic are left zero */
> +	*info = (struct modem_smem_info) {
> +		.version   = cpu_to_le32(MODEM_SMEM_VERSION),
> +		.major_id  = cpu_to_le32(PLAT_VER_TO_MAJOR_ID(plat_ver)),
> +		.minor_id  = cpu_to_le32(PLAT_VER_TO_MINOR_ID(plat_ver)),
> +		.subtype   = socinfo->hw_plat_subtype,
> +		.platform  = socinfo->hw_plat,
> +	};

Aligning the assignment operators is 'eeh'

Konrad
