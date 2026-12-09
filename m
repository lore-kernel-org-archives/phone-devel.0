Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827310;
	b=UGe7LukX3TYrnE4ivri727LYbhbJkMkvQlRSxJcO9WRGFSVWwU2xWszwVZ0hDAF4TZyl
	 iZHhOT55NC1xObIxJssRhtmGaikPDGpQkmFEDiOCdWmwVYpo3+7MtH9IWgQNx0HW5F4c3
	 ANba5js2r/e2yDi5BP36xYLR28pOUjMeuWxgAmCyMDKzGeG57JdNDqaBTAm6rPb6fOmpu
	 EX/r60Hg9hQgQJ7cLG9gc8N7ERpKXD1NLMZs+gjrUPMPgRAuNK8An5orQzsyFuqsJzGUp
	 b4LTK+vTzi2UgIrpJPVqRrAuj7EEFy87lx1+pxQgmTIss7TA494zG+gZfffhzhGtmzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dx/gmBqEWKGJVoyp940UEiEDFDSf4Rd9PmaCU3X2SzY=;
	b=5sqdPW7jx2Bs0oNcDQY6uCnS3gND/P3tKUpk9tRwP0KZ8kaOCljZE+zWS+jDKzLc91iC
	 qlfAjVgj58XaLa4Hsh097HSZsHP2M3oQVGSCEnHnlx31G+/X3or7gPOP6AALVnf2WmBSn
	 OzDVZm/AeGBcdRJgohMSgIOnM6ms4htiF5kHn9qKcmR+5YrE7NYf4J6X9S4iufHmN77vD
	 kf9Czok0C5aOmKgF824CExC/ZQ/Zs37PR1E5ihld1/5Lz/YGeWIbZtbzHf/s8f4ZuckID
	 8ClMmIAAofAgfVmhQbu30USidlZS9OwXieFWOxcG101nBuRoRWIBmYsJrY9NnhiEq+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KmBi0X/Q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbrFGaU4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978A9606A336
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 14:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978A9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KmBi0X/Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbrFGaU4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASJuq2324492
	for <phone-devel@vger.kernel.org>; Wed, 9 Dec 2026 14:41:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dx/gmBqEWKGJVoyp940UEiEDFDSf4Rd9PmaCU3X2SzY=; b=KmBi0X/QAr0ZbUNZ
	E8/DBy3+oa1S+br/pZPVRRzaKd+JCvGKkyWXo67GlDaxzEAOHTkBWEmEshJQkIuK
	kOc3hXWM+AtxbYUwiSvcokyji+FGI6Cw3uV58hs8zYnJhNQ19avWQZ6YqF6tHpLi
	Pgrx5p5+VDUSvw7nV3GGovkzLak5fFCZ6XlVsdfFFwskstGj/jDVSEklxoiW4CIS
	gKbwDsbgvq+6RtD99ogeQDrG29beqyO279TV+vLJfHELNk7aOb6+6uByNg/Y1ev0
	WfdRq50ZVuGywjnwmHwdyV56r6ueofEf9yx0ryBpXpVtbjTfV2+Lu2oN0ovospZJ
	4mw9eg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhv23-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 14:41:48 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc2c798d76so28004137.0
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 06:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827308; x=1797432108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dx/gmBqEWKGJVoyp940UEiEDFDSf4Rd9PmaCU3X2SzY=;
        b=VbrFGaU4RSvr6b7ZBmRl1n9GX+QfsLpgFXV+9kaCSaUJPyqdhP7FwDsE/6xDhGfVcx
         l9XEDYvRMIhVPeodMM7IpGcFH1tTNEyUp2fWC3WstB58Zx4aBnsKTcPfo/OXZMerWLjr
         dlb05sX7ke2q5gdNmQmZ+mN+EwhdO4Rl9iSHpKIXQYLnj8Kj/N2ScKFUym7NJmjr/r9i
         QVb75iermKbPW54bD6e6IcbibYxkRI5YsRLfnymMSgM1ee/wgGs0y0Qhr88fcTbtu5ey
         dvdsy9FPumEWyA9tYdtNtSiiPoPkV5a8y9/DoaUFnLCqkiE5JPF28PTsO2t7zwqvtkR7
         smgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827308; x=1797432108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dx/gmBqEWKGJVoyp940UEiEDFDSf4Rd9PmaCU3X2SzY=;
        b=v71Gy13rtUL0hW/EgR9rAvdlLtwnqpKCNyhtxRG8w/bvmUZNw5dmAwRQvEUwWhD7pi
         fxPWFsKg5yW3XUkAVnXwLWJpcRzB1uxRsn32pZdREA736g36QuGsL94AdJ9tJnQVgsFq
         kJVRLniucszkh2tnEKRpmu4jK+ItsGuwS0hQdsqVDCVzcEiohmHCVWHxAR3oLuzAqF8o
         AbAY/eNa8PFyg4c4YX7AXCUPwLw7bCPX4yrWH0ZU5AyY9I09HtKZNOG7xfa30rUmfzBl
         Erk8cauHPtXPlp1NdAtZ+KyIQmBBKPObwq86/TUyxSqnUA//o0ji6rfIA/GG56guV1Ir
         DPhg==
X-Forwarded-Encrypted: i=1; AL+hErFkUhQRiPJn+EAGCFaxKrQaQkkSY/mVhiQtvUXrwOq7S/otpUOneIhE3P2jgxPQd8LIh6t1zwCG3GGfQA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1c7fNZgW13p20fSdunMTMCRxWRvTZgfGVXvevPyLMB1W0JNTs
	Y1STBF2mWnJYSTmN/jRUDjGWOeJr/P5zbi/DbBzl2m95nqWWLCgvqEJY0885LtPx/iDgeU3tZoK
	vu3JwTF/9FRmKb3fCImMv+GjJFpop219j5kbKKfJcXBFuw7nibVT7Nf3cgCN4m2SLKg==
X-Gm-Gg: AZFdTZe4v5YL+3rGQkfUjwSP/328JdkhQPTj7dcAbTs7iO2WastrnCK5YJ0Ng1LTWhd
	t83PBGtnKcvD03UeYihYLfPA/xmFuoxvkwcpuuYuPPkgJ2kOKXZmLoh/ouRW75P1BmI9HL9kIAw
	I3006kjXpK7HWys3m+4a9jS/BqjEaRcTqF5pkynrb83YmZsE9D8oVZ3/opNXWBSn+/xPUmLmtQm
	pq53FnASQVgRCxofl8IdW7vd7zBWYhtaq93n9e1/Fe4UUsXeIkXBWKP1FeK7Ge7bZrmAeSI49t5
	MzyS2YykFy5bUJpiFwOWJLE5MF8bizb7iSLs41+rLzrqfuTT/4PR3/N95gCMttizedkD/n+huRa
	Qei8PU30JWsyfMJze1VGnpDE5H+wdrqMdJ6ELsnQQ3gNrwd8+gw62KO6Y/qiZ4mjjgZMmAQ==
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr588111e0c.0.1796827307482;
        Wed, 09 Dec 2026 06:41:47 -0800 (PST)
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr588089e0c.0.1796827307055;
        Wed, 09 Dec 2026 06:41:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597984ab9sm88091766b.5.2026.12.09.06.41.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:41:46 -0800 (PST)
Message-ID: <ee2097be-65b0-4602-aaee-eb1ed2f3124b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:41:43 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: sm7125-samsung: enable remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261207-sm7125-samsung-remoteprocs-v2-1-ee67548c1880@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sm7125-samsung-remoteprocs-v2-1-ee67548c1880@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: hddpXD3wRH-PZ8T6nrtXvSLt7jbIClOv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfXzkDVXgg3Do1Q
 N2ISoyJc28wmYg7xa6XULcctEmIy9faU6ePS80jJPyGVU38Fp/jpkUJKX2wQ4JJDPR5AzbEhtP1
 0YdBAKb2I9Vfd6d1hlfDnYW1eU6+1YTexwsm6znCDXTvXl2rkO+wjRAWK1K/09P5NjJe0WzmO6c
 HRj5swRGRI4yS384nNCcrtFZigRs6aW2BR9OybBRIRTUNQRBaJJ9ccQv7wwZVfYiYtJFon3rjNp
 +R8yDYFiKEi1MDjhkR1XZ1DRaAHOgy7cO3pwMGW/ub5h7TptQ9AJh6U2t0qowIo5v1vmVpfvQKn
 i9TrBPKaIw7YHYmf6ORBUZ9cTh/vYJMGssQkqQf4erk9XSi+yFEkcUydQKe5drJbATmf9atqvze
 508dW6b4kRr2euVSxSyxJ2YX5gEEvMNEx6v9kJ65bsX12y1CNDTVr5qDTczod/zGqJrWuEfPyD+
 u7d+F4jDduGr8R0NJyw==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b1968ac cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=yWYG18yNwIF3Ul7jcgQA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: hddpXD3wRH-PZ8T6nrtXvSLt7jbIClOv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX1VT+zDxVOYq9
 wIRD7JpDY1xF/TcFn35cDgiqPLR+aQAaH+oUjdaa4qhFU48PHk2tMvZdnhIwbgskS2i4RZEhHXS
 m9fXHsmMD0RQRI1So7jHawFz0zvR0Ts=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 5:24 PM, Erikas Bitovtas wrote:
> Enable ADSP, IPA, MPSS remoteproc and Venus video codec nodes for
> Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> +&ipa {
> +	memory-region = <&ipa_fw_mem>;
> +
> +	qcom,gsi-loader = "self";
> +};

Please see:

2279111cca4b ("arm64: dts: qcom: kodiak: consolidate IPA properties")

Konrad
