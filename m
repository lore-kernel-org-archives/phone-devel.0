Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328022;
	b=0teRrD8G26hI1qM4Q3zQgC33b6FQeAaLmYJSmrpHIgP/Pprvf9nrHbH0eIwM9qHLqXME
	 ghsJgGC9AQjgbIVLD5qoqfU4hM+yajRdvI1sKDJKHtOnVweazgm6qKWzuuoZYHs/lxZ6h
	 mTzU56RCzP9gCljDcJGaD5wtLYK5E9mHdOZwOaZx5trRMt+MIz3uiIDe8yniCYVn2ciLR
	 Xs4kYjd84sLsi9v80JD7tRlc/4hdsFrfLq7sPnC3ZEnbpnFami3Z5UNKO7ZIxgb6IwSlt
	 ScaYOqcdQqwwRSDKDgrrJ9rW8aA8ki7avEJGKOG4t8iUSunCijO4YiraRX8Heb6k6eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328022;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
	b=M/8tCm0jnmJxSFZxrq3W7k4V+jAz8riJQtSPgqp0r2W9R46QSskrCgy9wyQYEyI1CwV9
	 1jjhamCfBUTne+1EVES89gMc3OZ4adycldQ/twmnWjhpwXPco7DfLs5gPNpqO+5KAQphC
	 zQdci52kG1ZBTDd9Yq5PGLK57JWhBgod3gJrLUFjRoC1JxMaErri5JNzlapuLb/zyc0f+
	 WJzKuEdLq9d9YWXFc6R18E2InftFC18MEwuFOr7GaB2tCQ47pmryHHfw1AqGcKkgf65xi
	 f+NzPQcHp1V1l9CcFimvi9K+fhnhOtN5LvVIF2xFCEYEjx9a2Ou8ssGxPbP1QQSGHEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S/q59zJY";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7EB6606A687
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7EB6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S/q59zJY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Xw6c4029526
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=; b=MSRCJ0qyZmPy+DSu
	oj5kpeENZGagHjPhDJAPPavRkU9TuMMz0KhaGRHHKgMjS01im7ZkzAxR2sE5K3rI
	n3HcPhpHMLqc2rTePGWmbT8IBSN88o2mvyolUp09mryfsa1jRw0GTEgWF0qnI+y6
	OloLpQVav6FMhFGwbGkNMbtZAIHV6EwbG8VBf4B5SV42xA8PZWj9vMeV8xVaeTcH
	ac+pg3Bywyup7soR4414IvWs47vbP13GXkFVF7C2v+qpc4XbPUvnqyUWB0DkaDto
	ywWaaMVSwSfldhG81dE1R9l9wTyrrRHB960yizDpWcIMpc/uvAVgvD6YBUwxXaTd
	MCyOPw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh091by-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1077711cf.3
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 01:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328020; x=1797932820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=S/q59zJYeT6lO5rEoN/B7yFg2Hti7V71+Jo55DGkwuUZroJsxZ2NEWNX+FIum3xyUq
         tDj5f0e6q0K+4/p+P/ORZxGVrHg/o9TWbsS71gR74CLIPtZgVO6TnOGMoVk0smTtPh6W
         ES3U353xS8DukuKhsnib8gfQxnb9W4Xg7kBrp11P7nzo4p1ZkwYNwMO4XJT7rIBxXzf7
         5a4ZJBBpu5SqJYHSCP85RIY9+RaQjsXx4ZDSSEnIDaPCd6KqBLGoVmC7DThLgLdu2/YY
         DZ2yhBdtKztPZ6toeZMBog3EzpUSh7ZFJkj0pCfCXfs1BCGF8e8ASNINeAffbl2XafEW
         XpeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328020; x=1797932820;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=eAKmAy4NVAY4mM0hqmDpxmiq7lcUTeBzl1uz+TzTvJPbXPMt261eZPSI/a+bytrNXN
         0qAbiaEiKSPVmdwdVx5YIuu3g3kKFqncgQ7TIxDFz2YeDG4RIHIN3ziSiH1H79zAcG1Z
         q5MhgIWCi5BQ1RcN357HIgMKLtIoes2Dm8kA9JJO5TNhh3+dMprSajRwQ1OaKd/yzBe3
         syJ0lsUoUGs8SR1iyc7XeM1AmcdX2Wol3hckV+rfq2IOipuL33uEE1lTMdw9uw/cf1zr
         BifIY6psZL5oH4jkQp+IdMjPf9O7s1QOMcA4Ud0mzBKdbpQ264KLBSSo8tl1Yphf5GWf
         Yy4g==
X-Forwarded-Encrypted: i=1; AL+hErGbYoxWs63EO+Br2nm6Op88h849v4al+Vahg/axA+hdPgn1xd0V9ydUmTkNQjl6kTKoFv0wq1CX6aULJA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8QYLlZvOmt8Y/8EiAwmAKma8z66DmEzGn8yxqgdx7HwSmPUH5o
	VobzNmpWxQHzo1ZLkW0/CVTw6W+cryJOYGaFiq5PeZKiEcWhWOfQy1z2HL9I1t49vdNAziZtIId
	JVTiw0k8RjYpEyO1rDFbyd9SAMz+AZU03UFPYQHn6sZLhX/ZrU9sZ93sMLygwfrMHiw==
X-Gm-Gg: AZFdTZcgvIdOtxXdAbzkNPhyZxtaNzKLNqKs1n8dyZdSFZlJ5t+uEdnaybjy2vXB2MP
	Upociuzr+gZryDTDNzd3FcI6/es9+r20+TrDl8KEYGjDH6A5MihF29XG7tjx7xRrFTvWCDyO5D5
	+3Bwpc0w9UzxXX9PRL5Mklbdp6DMDkXZ98ft+0wROqL1Dsjmf/H+RWHKYyA+D83LH8yIVooYenS
	w/rlzLx2AqofNydW3mwyWWdic2BnAhVTJWCUmMBklNg7R5VXVLD5idASQVHfp3anFXPXNq58aYS
	ZHJGNhkbCMZY0YrFVd74fJuQKWO5A06vVLJ2khQprKAze5M6dEv4Hcp7gke9KyOBvLD/CWHJMTQ
	KdIEEu5rFA4liyhjgPP9VbUDyT8xhf4X39Yse+3SRCBFoDxNAMxkNh/Qt2kCGwhtyTaZg+gc=
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945471cf.5.1797328019982;
        Tue, 15 Dec 2026 01:46:59 -0800 (PST)
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945071cf.5.1797328019478;
        Tue, 15 Dec 2026 01:46:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39882566b.7.2026.12.15.01.46.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:58 -0800 (PST)
Message-ID: <b4d5a964-2f0a-4091-89bf-28b1b2287257@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:53 +0100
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
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXyb5hSq/QJKR5
 +r45t0ABEL+IuUN1y0atM8GVqaIUXfHzUZ+dn4IAkwYcI0UO4gAadL8lW6DIoHQBdFjMTM9LuEo
 Ind9jjr6TWC0V8Ji4074iVm8CMDS/xbPUBBH7WPxjBoEl+9UFlQj6rzRg1nqTcsrvVhMCthaj1c
 2jmxrtS4w6WMenmBWtdcvTprskzNJ9/aKB88uKpa+/GifkiToORKkyVghTJSzSqA11wcTQZqMTG
 2ycfWwemvksYxGroF4RHflD85J/ejNdpvVKXsd0qBImwIWOQjRayPX4o3DbV0uUdCKEtePV7Yok
 xegWylM0Xion1FWlGww/eIw2MFPwDmBYEMRzq2UVAhKU5GLlgT9Bk4IzUJ0OCeM6NwYARHUjN2A
 zJhRkQ+hJ3m/wppvBUFFmsGqZqa5elgL3+SegCLuWlxUued21Vq6g99y0YZCosrx7staLHPEFsb
 oOPxn948HSYA7qeON0Q==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b210c95 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=WdQf8cBVrmNyLlXc6-YA:9 a=QEXdDO2ut3YA:10
 a=TpgoBOgV9RAA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX3l7Ua9ssKs9e
 cXoJqIa1kBj7EgHbjagmyeQwYgfX42IK4X2OLZx/C18I1oteHov8D8T+AFLBGeyJNh97zCIKIxp
 9IEhIaOMEV22Q1pBeOAvNbhSUbEfL38=
X-Proofpoint-ORIG-GUID: xu5hMGyJjH2LJsrzXbsjm4NQpVBxZ5hG
X-Proofpoint-GUID: xu5hMGyJjH2LJsrzXbsjm4NQpVBxZ5hG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.

With the other comments taken care of:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
