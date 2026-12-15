Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327983;
	b=Ya01/U6EzPGb7X6sH2BVXaV4twWu4EB7+U865I+95OPz9Kmmo1opGqGJdXfK83kgoNj/
	 NguKLxMOvhbszahMtseCuynxfjj1qxHFwpJNpToaXSlxenGO1bMFKzaVRZY2wze7kNZXC
	 S978VE6Sz1z4tsOZr6nDFt1lFNK9BlKhWU5tYSCPAMuiX9j6XJHyO8FrbTIqjDhavmu+v
	 nRP0MxlS0dF/ZvS7Q6Vmcpk4X9s4+yke8gEeSBK7CZpPSD9FUXZkGGSccPpcLB1qO+5Mv
	 d8pHKn67HfJDdASJnU7LWm7/nTumnpqyVOWH5lZHgY14jsdvADgmguSqH9pKMy8ZiLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
	b=BoXm/ja55+8tVT0cgLC23bdb4La1QNcTgbWfKm1pJ5Uy3u7Z38iSdk9Fkxf9Y8Sk0k4R
	 /VR/VwYVjxcREzAH8LgKDUjxDvInxIzcu9VBNxk9oTpCkvxPkKH1ZO8m9X7YnZpAwjR1p
	 jFD/2m4ppc3E+Zbqj52B0KW955wNwukA+twqT0cp2iQfur47XumK+7ES5yeDI1gZThmRt
	 Zz5zRFaxoawkQSydxrYfLiXlGdtAetdOs/sEnxwJ6atTNhkTYG09GWIkq2JDjLLrCIXK1
	 6u7d750AjcdDljGKkl8zClhVtEdlNXbysDsSEXXI7Vphx5r5BYEvY5Y8qGngOC8PfCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ly6YZoQn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2758606A31D
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2758606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ly6YZoQn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF99E334125741
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=; b=IV+ra+lX/dZqIsFH
	PXL1MpGpHUByZWEy0UZXK2joTrlC70FRJhrmGs6TgXFXvsWx5kQkkUqdMBgnTA9V
	ZlfolBUkOAe/4wHkZATXSfNkhWLt1j5ZsIidXhAIC4ZwByh1m/cj/27rks2Z9TDA
	87OXm5fy+HwAxdGQMc0JVWvI71LhEPJFvJCuSmzP6lhRT1bmA1DLX3hYaxFgSY3x
	MS0UnMmcv0QxhHj6yeaf/7cAJWbaYDzbNXEfzr33xI9n+ufGcuAjFZZ2JGRbekOh
	MYKe3BEzOH+F42TFxVJOAVT/d+fXnDCVIUFuGvHmAiM1Z2R3lfcbPUI6dezFTh2P
	wMxdjg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf20sp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94ca150e6f0so41585a.1
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 01:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327981; x=1797932781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=Ly6YZoQnUYlPq5uT4ztlZaodZDgMt1A0ziUluJ6rOgIKc0yGfsy6mn9WLMj7y64Gsf
         zxy1xOZ3H7lfOmavvDotDRD1qEZXvKi9TuiThScR+MJSvDknOqBQHR/3ILbr6cDyVp3g
         w7PfFQffcZMB6Ax4IawOVf5YaTUvQB62twEP6Sc4uWUNq1HbsXGLVB1f/PWLuWMI6wZa
         HhAFe0COGf9/kT8nhHfckJl7oHmvcLg/OMutVGjqREinftHhe3bqXBtLTZXCGQX18ePn
         qhOJVYqjBX9EEX4Kdtuklt0uQNQkmMIYu8EmiG7lURxjuK2SDVM3ESwuyJb1hK0Dam8o
         8wlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327981; x=1797932781;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=rU6hGtQ0blkfIrtowOTSluHTdN4rbDAI2Y87lA24eZWEGOANl3vgXxGBawK4sJ0N0N
         NByK8XgkevYuJ03/IfZlUKdE0udNSwUg/ve7daGY1tV9OgA2xzAEL2wEp46FjARBC6f+
         ncUjuAf2Hmlt10yujcl4rXuJ9Ykz30XZibV/i2f73iZ3SVOaEZh9D5JQ/qDp2pWZ0qQB
         dQCoETcWqParryooDxYvfUFcn6XGGZ1THuRj+DKvN/ajv4lwaPH1+ydcKloewYcu7q9C
         LbLam/uJ9dVnA96BrCgtJCpDzqIPC6lm/6VF5UahH30BvuDdHynqfN9tcleuLr2wbfrD
         +IEg==
X-Forwarded-Encrypted: i=1; AL+hErE52goGz7lF7W/ztaqZg0UNkgOkr3e5FEIJKf4hmK3rjKySc1tk3da55gvUw6pggiNCKeL7Yoz5yeqWfg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8XZHX61dSzDcvxUF8OYLUv91Ghkswkh7TiPgUa+f4nGkhYXQq1
	YCvgw0KosJGgvAoIevzRgARvH10qYD4oZCgI5+6e4+0XfMISLlMPXmjx78mEJJtDMM5CH9fpvUe
	olSeQoaTwx7WjEZ4dOtnDecJjCAQ8B7rBXdzRpLAH/wKI99TQngzmyb9hAcmUk7k4sQ==
X-Gm-Gg: AZFdTZc18kvvq9VLPuq7Yr+1imFO2Hr7PsyutyXTw8ARJ9lJmpheg/WJ9oa7wVk1ZRl
	oQLEpAT4J0eXNlTfQzpPppAltGR7rocYo0VOP+kuyV3dpF7iwrQIXIDD0wy8/qwon+P8YsjJrHH
	SDIHlmfsQ+1oUCbjqqw8uPXSDm6EJZrKk5smn2fl8FMLgzuaeCV/ZKDVNbk0PEbJVV+SEF2pI4I
	J2pdaC4OzdXosWvUarRBAjA/lm4liPp/uiDuY+us53H3pe2yRKTPC/jbuMbDec45Tb0isTcsh9i
	aWw7dHyEw+Pfr0PS6y4WT872zQqY1LoMnyWroW+BiSDNU8lf9OTY1Zaamt7TQcJmPdXUMs7j8nU
	M4RUxQlyoWAScvEvPz5JVSHzskV5GDQZRp+NDy+aAgjIsI/9RYrbhr3xGcTRzzTIimUiSNvU=
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247872285a.1.1797327980890;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247865385a.1.1797327980254;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036263d9sm505404a12.1.2026.12.15.01.46.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:18 -0800 (PST)
Message-ID: <13ee244a-243f-472a-b992-1afc2a56f16b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:12 +0100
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
X-Proofpoint-GUID: 4J694iGbGm88_3luDTMO5GvE0-nAPsIj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX2Mxo/eCJV9lw
 ogbo2DacF3ZWuCYKhW6WBuVCwuh3O4S/Mh/nAAf4wR5CZFfhafhVVce0VYPfSgd5jdTJ08iPnTF
 37FOqQNKfe52GmxcQZ8h3EZjszZWs6lkaYIyA+E/5st7eRo6gJl7grtse0haEBAbE0f+nU5sEqo
 pv3I/gal6uyFEBqz94sIT6XV3dKsOnvPRiTFjF4gPVWVxDmdhQWO3qGtT48ky4wu6znD9lsi73F
 x/1O6vIfQLr2eIj8Q7Rw5GBsJjJKW8zha9OJmk9Bo1qzUO1pR9HOZiuU1fr8Xi6XCt3+XSB14rg
 9EQUQqI53u9wcCYRJ6jO7uboW+zdDCemB0TBWMMBJUP0hgbPQqda8bXfZmK2Ob5GG+venEJ3SOA
 kmyAKVA9H1l26qP47t/k4wWmfel26A==
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b210c6e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=OuZLqq7tAAAA:8 a=NR863tVgglks16w-jwIA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXwkJ6KsehOiad
 /XKU9PAFBFPnSEWupBuFU02aaH/O+r73RuJJ/iduwI0sPrFIL/KEFiKIHMk8VNf5w56178QorwN
 QmSCl+no1oqpNBs9uV83NrkPf46jeJo=
X-Proofpoint-ORIG-GUID: 4J694iGbGm88_3luDTMO5GvE0-nAPsIj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
> 
> AI help is used for calculating qfprom nodes.
> 
> Downstream reference for port is [1] which is very lightly modified
> version of [2].

[...]


> +			blsp1_spi4_default: blsp1-spi4-default-state {
> +				cs-pins {
> +					pins = "gpio14";
> +					function = "blsp_spi4";
> +					drive-strength = <2>;
> +					bias-disable;
> +					output-high;

The driver will assert this pin as necessary, drop this line
(also in other places)

Konrad
