Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335890;
	b=WqCqJsmvCiRhyWIWG3Pm7QQeGyiW+yPUcC0yMkJMFBZ26owZRj4XI8SISJR7NZrO7beW
	 z2IjzWKO8McQH0HrUotq51oHfWB9EW1ptvjt90nvfd9530+u2jC0tReLFgqQRJ2ihq3B7
	 i/8tJXdLDmOUqd4yap46/7N6UjhIiOl6TzQM3HIm9GIlESf1/Mj4OTKk91aJSP0v2V7nj
	 Tb30ezRGR7+76CwkjTRNw9s3d+dyfGTZSdcIkSpcmpeyrTogu1KhjpI7/xeOEgYiGKuih
	 iXxU3mNcMnm9AJY0U7zwBgn/Fa5Dc289+nwowpj056mLmxhd21oeR8cDjvW0xJMOVWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
	b=pnL1NFDWY470rZSJHAc48zU7MZO8QcsVPXx9RxHxKupdCJEX2cKRuTHs9oeLYE5H3ilD
	 Ca2gTuCq/mGwiZAZK8U9AWp/9Nq3CRuMylcoGwfSgPevY5SBgZMJiSdhykVcf6JjuI88B
	 9i8V9TertqeLATwjDhGJJJafU1r0itiVLvTDhQ1Ldd5MSPnrV1mqQzZQkTuCs1C2H+CYi
	 4Jk88+FArxLlGek515c73NzV9LyXI4v4820yvIYIis7PiytiEuUcCg0p4nVp/YXmXMTOU
	 olPAU9RpU2xNwMBGAi1U9B0n+utkIu3w8VcUoMKa9p2hv1VteayzmjAfLynDl5Ux2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFXLqr2y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBC3606A336
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 11:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBC3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFXLqr2y
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFBZL051749267
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 11:58:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zxMQPxaLN3xRtrROAQdusBD3
	75YsMEoV/6Osbmcvbg0=; b=ZuzikiOWEBNNg4gZsWbyDDJ7La9lPljnbye9/S1p
	W1of3V5tgo3ZBn+fE3YRe+FKCc+XcspG6hXlXoqks2hSqrOzalwa8MIVHyYUXsi2
	HJZK/5w77f5HEkZqlYTilC8Ukw4TnrlSKBzADOVmUGyueC/DM7+gnmQTXe0fjYwy
	eBJUpSCAXr16Efww9zE4tl34tEF16o+Uo1eMDyn7SK/IdWzptkCq7wssw6Q373xI
	IiN1UMSJzCErgF1sCqg/ySeewIFbFaboEH9Mu+EAgRogLkOzA3iWOsEieE8UDfI9
	dtYQCTPEXhGl49x1Ydef7kOi1iR8mJnGSTVJLD+OWIhgwA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1d1r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 11:58:08 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e8d663d7aso12551001cf.0
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 03:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335888; x=1797940688; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=NFXLqr2yqakBh9DsdHSePi2V7IRHoOdDUg3+mLN/vpCqzaGRXVttaW68uy4154kGFw
         BH8tJqF42SPcSuprMzfmPv3sl7wMZq0KUnCkcTm6us9KEcupuyJhtz3v+uvjR4FAoZca
         Jk/odq1bxjUi5jr7tr2j0uaJ18lUQXzqG0GcqfSORUM5TrbI+gQnpkUZs9nXvamUtEWz
         E8MGiB1zmLeHChmhMl1n00zfYGRJYJzL/bB5FxKUkVBtI3zPFaUcH+ZI49STqjzqvZNe
         ZN8MtWOvXRqDSopGJJua86r/YfYpDFRkExtsLnQiLVlLYY0DWsBtOR+Cj5no7H0zMuKc
         SrYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335888; x=1797940688;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=U7o1s3u0001IHPzmgXuzhmdDVujqkNqnkjouxdGuyipKnjZklx5+1zmhZaXsnlzQdG
         GEF97PWilCtcMHpCIqBqTRKXRIOSekE3UEdiGQGySQSTEvkdwRZCv/3x8GMfB/yfTNG9
         Rn0P8N0Imj7UeZERrlwVRvOXmf8+wW18Ae/d/wkPWEeEu0zZVFhKBS9XcSQbLtQ+G83M
         pNzedKc0vhS05rGhDSv5d83zBJGKkOOZjNvT/PZ9kjXVw/UzTHCe86AzrG9VEWNjlO4v
         sg+S6fJ9bMfnSx5hps00qEzdON4s5u5vIrTVC5/uBcoD10PxLpcR8dLW+T0PZGiZFibk
         YQXg==
X-Forwarded-Encrypted: i=1; AL+hErHFUhWsxRIA8DaDK/veAZtBtciQQsEtKgovuTSaJOJaGTG75CWGehztxQfC34Kh6Jzx2yW5AYmadwfvGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHAf4UFW/wWJVTm7ViielQ0SWDb7NLEcjoLiAgLkvDtPQOzKMS+
	Ll2GQ3m+j8kdZeGVMX3mw+FL7pMYGsnYeZauaIDjjF2PlY7rZbw79mpFK7PPUVG8gaNlKORqpDW
	MXoeZ1K6aWRcOFgz2y1NtjwavovbzMAEPNenmNBNQ7NMOUgoO42D+YpZR5H2N7/75GQ==
X-Gm-Gg: AZFdTZcAGgDZJ6uziOqIYCP3/ctkGR5UuBAusxTswlJIN3q3E7ylgc0QAQny2RiXeCe
	JImB7L8N/JNW+bsd+XWEv4u3gjmTnjHmehivv2FzzhzYf9BhFVGwDV8zMzjCdjdaI+evfkohAT0
	rYEzkzVSgW4RoMa/Y62R1qnB6pogx9hErT+fazLzDkataej3YsMyPBQ5jJv6bz6eHnViKTYuOxO
	c82GLLUIsEcuOWhT319JHsGR3pfHJhpscHo5nDDyNRFeF4P2MeNJcNdOSHRC9TayCeJIsrr1E7A
	mqJqApNZbweG9BhYdY1OHL7pD9BmPGcmwsJS/wN+98pDVweUuxxO7k+0VpVNN7V1okD67VzHEBD
	nqP2GaPkqvseR4J+eha+2swFQF0+jdgSyWcOVe3d9NZFxPkjDLOHXwcr/IZgdEWcnGFCLLpxT6w
	==
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503701cf.3.1797335887682;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503061cf.3.1797335887092;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm3295644f8f.2.2026.12.15.03.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:06 -0800 (PST)
Date: Tue, 15 Dec 2026 13:58:03 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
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
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: generalmobile-shamrock: new
 device
Message-ID: <sl5vcu5qbw5h3vouacwvi7fdcx4eeuz32h63zrmahppyetqokz@6z3htns6eu4a>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX9Nmf9XgIsY9W
 4G+MEROgR7zxYuFq0IMw5Ie8bhyRp8XG3Hbzw+H84Vh/cj8wruolRSCiYooOzISOfGsOxJrxTiG
 22hLFI4t9/+oNOnB/y2ZQjVZtpac+1k=
X-Proofpoint-GUID: JjvayWcY3CTahGNApGQh5BidWX_dFIyZ
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b212b50 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NCdQflJRAAAA:20 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=gPgdecO3v_1KJYKv7AYA:9
 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX6wafcR2ypiK7
 JB7mGO9L3K2UGQ3W8xr9Rr2f5wjUpjqNN/EGT+9i1bFpws7gWxTaNLf6bBh8kcX+Q7XcleDKJIW
 Rrj8htDAZuG/MZdP3Hqyg+7hTtmAW4IQfQOXYGyeDmbebnF79XxCxHW4Eq42sdNV/rDPIUqrBRB
 tuFaB2bOvSUlFzvWeB0PFz73jqR9GP9aIEQ95eI7fC4pR/PFFij3Wpx4UVTVcrOXICs5o3flu6h
 VqJdZzNPUbQrfPRxOM+gugrq9LNEt294/hMbKr/dZm3Ft/lBVf1Fr46vKqzgz3RURynb1OGiukR
 kzSeuqMHJaBallDeuuS+u4xXBd3rwc+Zl09RsK8aE8+E3MiEvUyHRwk5GqrL30iAsbVG2vRb+1a
 h+BgurSLlyVQhWjKlYKZYJ9p4OmDV04YMbKRAlOntRJ8Pk6aPuygf6DGOun9bVVuVSVmv2yIWL1
 DzZWW9aZRHfZlCzcVuQ==
X-Proofpoint-ORIG-GUID: JjvayWcY3CTahGNApGQh5BidWX_dFIyZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047

On 26-12-01 22:43:50, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add General Mobile Shamrock (GM 5 Plus). Shamrock is designed
> similar to L9300. Downstream reference is [1].
> 
> [1] https://github.com/Asderdd/android_kernel_generalmobile_shamrock/blob/cm-14.1/arch/arm/boot/dts/qcom/msm8952-l9300.dtsi
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>

I'd change the Subject line to something like:

arm64: dts: qcom: msm8952: Add General Mobile Shamrock
