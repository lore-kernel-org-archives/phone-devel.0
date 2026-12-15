Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328003;
	b=VrZ6V8hE42KWxVSPLiyyLNbH8MValF210om2qFNuT+eP+kYU60c2Rl5QD1jijwCqhjTn
	 cYFYzLpqF3ZXKQa8RwiMT6L85Ov3ImIINm17olmcujDL4h6CiQ6Hc56cDMxj/xXFepirW
	 vmeMEshGQ7NDSCT73/KvsRuy1v3Cl9Sr/noYmbq2Pua8I6+Ri1OKf+RGp1JpUG3OOHeF0
	 N1nOLCAlQWjT2ocnL6/FczufKjCOAk8otSswOIUAFX3PBaRmVsK5CVV9bbaHvuf5aVnDD
	 xCE3YBn4yIDyb9c0tPx8oEGakq3no9t9UNMvhEGEqi71+K1u6mcjG9feYAnf2XkAvYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
	b=veyygFzBKPESv+BhxBbsAoLL4omwXi/3Pr7wrdXltwNwAiFz1Qw8+F3hhXtSxPGYoaVw
	 mrpGjUuIfEsrLJ97vsn3k8Mm3/yYpqP0rdLg2Ng55vtDMOk2WC6Kkc3HjUautPOjnKojy
	 7lbB5Vh/7JZutkF+IaJT1wj3I8+OQ9IP6nUrz+62PiPBuBRaIDSiKkgxzeGUY8a8KG7hF
	 c59tXmHbfbdL3cLKlGwf0or2jvydZnwVdrfNIMXbHvAXxnOibyeW1LOJep9ZoV1PcO1kD
	 Hi/khsZ2D67k6KnUAeHIJwOnj8pO6jzUxXlb2ivwrRLwu0+1bg4QBYirhx1bfEEgu0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b6p1U6da;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CD4606A68F
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40CD4606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b6p1U6da
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9LgKL2170369
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=; b=Rq7toguDPtAOJZP1
	ZCaWu9uwOxQbRMJ2QPG9X1ORGxy4BDqz2K6M9jUrzBkozJ9yJai2/otiWzd+eCc6
	xd/Kw2MawyX1mGIT2pl+fsRa0mpCD7Y2N/GcqHVGDCWxey5xmaxKW8nnI8SFq4Pl
	pSrcvhNR3baRU7KN2VjuxE5q9e6Pb3leZ+dUjSGtypb2B5zCLkDEtMVbY2IxaGaW
	KetbOfB3HFyXYtv/xOT7wQkXD5+nCWedVE5t2cWj1XhOW9WUXwMZyTeN+NV6HCWH
	DFgSp2HS3bCVnKusoK/T1pODwfP+0/d1qv3VyblMsn5UlkFYkKWi4Ji3U0kPhcZI
	eEnOPg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9mew-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:42 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1076981cf.3
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 01:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328002; x=1797932802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
        b=b6p1U6dagFr6n2XkGDnyTBv341yfDFWsrBDZjFVm3FpHOX8/KLhW8u59TV5u/FuzgB
         fL5DLYW8R+Z/B9tjCzRW1IBTLTTTau3VxZRytCpftv3IX43OUyazav35GUZ8lvYopsqw
         i7Yr2PN8ZCSGAwa6unORLkdigu5SGu9S+rXnu0/nIP1O0mMEOx/QE1ZnHM2f89Vm93Va
         vlGc5ccu4f8b7K/t9DlvRI4+6twJGUwNMq1sVHW3J+i2SSlqL0VXVa/8Dw9H/GCnH2ve
         rIBXlWwRoys/+5s3HgawsuXKwy5S3pB4/3/GjIWuULg3j3mnlda7rhebar/c66jHHBLe
         T8FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328002; x=1797932802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
        b=cCFUBms9MqReeC3hiYPIBC+wTvYKeZlBLSP9WlHjjec1Ar+W19JEYQxQUxhvlsb2qz
         eSS263yQyihEGKrxsrRnM2o5IUnUAZ7R7kcKfnTvHQOziqEknVZWunIzHbbTwwC6UB31
         J80Ve7DkFiUSCrdYmy+nT+fHHWMIxZ34A+lwE/bbs4KUekWHRD56PtFUvO6YGJ9VvC7A
         J7mF1yOYfHNvmuQHWepADd71VYyKoCcPA+tJABZTNyigRD2KuZOa3be3I0dRt5lK+I8A
         Eeawacy+hQ7JfIOwGYTd4X5Xn2gkfZBi7Jht0ARvkinEfSWI3FQfL5u0n5uBzd05l/wr
         ijJQ==
X-Forwarded-Encrypted: i=1; AL+hErH4kAW7xO3GNaNau6rYbwxmzpPOjyrQAeE0aVnczx4wS+3t50hjTYpP6cdQKuoCmOIQCWRp7HNROP90RA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/QnrvQqSAEMoOKhOAhQonk3yb1w6U1Uu3G9C4cgTBU1WsW2QL
	xdbFZIpbXQRftEJaPIE/38EbtsE9g4L2ogBF+AyTssj+iQdLH45E200NhVDXjbRiboay0oKl+NI
	5J+wILEf1sgc+yL4DOseNyyCoJj0a638Dqq5bUXZZGLZ8AAYpJBcQROP+UudmqttjbQ==
X-Gm-Gg: AZFdTZek0fTwbfLkDdwTqnYFE6c3W8IOPve537MmiwRb5dc3hwcuGWRhXXXpQAOByCk
	D85Lq2ohtrd3K4IT45fbYoceVlU1b/Zi100ukuY98xu5+rjM0fbj0zac1f0ZEy314x9c9mEa1+X
	mzqnL3htW33Q04gqmb2bZ12wch8ez5RRH9esI45EjO96t5udONrqXiNmuj9TF7dIO7Tucz3TNKN
	oN91i502N5R1dC2e1ug7Z0U5fC+FQ981F0t+FLEnUWFyWCKHpPs+vH6TOGB5vAwn10Tg0fZnIOV
	hGzObDROKB9YfQjmiaC6NGY+TT+AmjFUgbLvPG1EO5k1ooTJYaF3KmwuwDdeNXvc+tuEPPTqWOI
	y7T5sCCaVBVGh74tTtydkzBL8tetmocJlP+cUtzTzLy50NQs6qoK9VyW2sdCynI1O1P75/b8=
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr33052821cf.0.1797328001464;
        Tue, 15 Dec 2026 01:46:41 -0800 (PST)
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr33052501cf.0.1797328000894;
        Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39857966b.7.2026.12.15.01.46.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Message-ID: <3b40bb93-e3b6-407c-afcb-b6b12fa3773c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:35 +0100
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX1RLnUtUc1tVs
 Fz1PM1+qfpE4rlqm22GiH3I3q9hsWznQfbtx8Nsfwg1yN9oBP6yPcdCfggH/AyLULi6fWb2P2ob
 GjAKCj0spcivnGv5caY3R+3whrreNZs=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b210c82 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=OuZLqq7tAAAA:8 a=S0lA9zPEKkImxuqWPN4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: UjN_SzP4co2fLGb6YhCtn6jEKBSjvpB4
X-Proofpoint-GUID: UjN_SzP4co2fLGb6YhCtn6jEKBSjvpB4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX9zY+J7f26IbS
 kUs9n2LbDGYZjGqYLI219M+9D6AL/JCyxxQ7AkOiOoMf1GmrokEyyOSJkDWhBAZcth4r1rg+4wd
 yOpIiaQlZWihDelXzxNDOBQdsl/bSVna9KT3ActL4XKn/aRpMP/WXhs8Wcm3ipoSy0zjeoQZvCb
 a8ZJ4Gr2m2ammpdQbzouQDdVJ4xnoQ2EYfujLg2ObzxhkcrbrvhQLxF39J9+K6ccSj95+WcFuSS
 wAA8C3YyGjJvGFwc6k/7n/cIJwocHB+CVGWE2yOueJfC6WIn+zw5HJcZZIxqLEbtjsIQpxeaopa
 DVHFarQQVA5PKxBJoimT13K3e6w8xF2lPtkZJKJ2EAplJ5kijghApHG79byXVuuJVK1CwGn2q3V
 mL/crENpyFy8LxW612pbFWZeMLcrx8p59pRv6FXolZcVZfsoapfIDouL+GbHNKR/oSdeV4Kmo0N
 i7p5AK9kCKuqLftATWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
[...]

> +		usb_hs_phy: phy@6c000 {
> +			compatible = "qcom,usb-hs-28nm-femtophy";
> +			reg = <0x0006c000 0x200>;
> +			#phy-cells = <0>;
> +			clocks = <&xo_board>,

This should be the RPM XO

Konrad
