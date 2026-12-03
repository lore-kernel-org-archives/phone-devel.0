Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303785;
	b=ooWHgxpZFOb6g+gVZDsbsYGmPtkOO7CdpaNvnw23KaD1KeJmNfpWPFKpQoLYQshdSR7C
	 /dsDqk7ZuG9sCWywle7zKlg6wy3neGwyECsIgKyKDyD9+VlrUp2eGfDbW8A1v5Eu93AS3
	 ue7rU2yBGE3XQj6jQKmok7yfrkIufKwy+NCeMnVmu1Qi2cSQ2j5/TB4zpDUwzzXr0xY6+
	 Rq45W9mZt7edprcYpu4De2fTksJYpe8OGZmveHM+XoZnLX0jmxfnSVNUE0j2w2YSlKXUE
	 VllfnY0cYCkujDD8KFsxILXRi/E8kfpduqW4jvb4qt+8iUQzL6K/Gy4ImjbQRBy1HHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
	b=cdu4BpxaJE1S1GGFj1UYa2IE1NO6SE2gjqn/L64yQbxzgJ7RQHU4om+LZanVlicS2la4
	 vTfbnh5zXOWY+Dq1SzdaUaJ9bsKDfM6yvd4q0CnkitTFLZLsWaE2ymd1ajNR0hsKX1MFO
	 VZTVmAb9M6JxssCOrfK558vJ6ytvVVq8rVaEwru4e0p5vkKDqxUMwJjnyTxClwKAJIZRb
	 PgEP8WmIM7UYns4/1m6q3m1EcnPoZfgzj2ZAxM1fnDSHrIlsIkNrfO8X0Tn3xYKYCSXKy
	 +5pzuwfANfEGeLJwOaFYZ9EUXXCaBF3/boAH6vjoRcj/RTP1tN9ry0xGpOIVp/vtosg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bz9anAfg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPc3V5PU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096DB606A339
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 13:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096DB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bz9anAfg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPc3V5PU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG4Zn186110
	for <phone-devel@vger.kernel.org>; Thu, 3 Dec 2026 13:16:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=; b=Bz9anAfgS+acOpyQ
	dJ+33PwteaXXNEL7koH2RskLP0bZEMzD1xW6X5n32+KVctuYM2iYcWx80Qw2dwVP
	VB3PDZ3hHQyhqUZfz0k8xHdgjSjGbWGneRiW9uYd1moE1H/bNZt4LUV9qSsFWKya
	0zCWt69jJpnPolCHwCq/ubUAb0c+j1y8kXLil9YCHMfViM7Cm+ojEX+CJXL7OJNU
	gbigI99AeXJzHnsHwiN7G+PPqYzjWh9p6foJgeh/PBV33+eYIBnq4+tI8d6MDby7
	HSOcQX49C+zduaEnPuR3c4cgxgdjH5SQodCzcKPFnGBwOTyO4i+GLacLGfqtn5AD
	Z+fR5w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hp62-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 13:16:24 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2d1f86515so608128137.3
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 05:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796303783; x=1796908583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
        b=ZPc3V5PUQxb/EMzt6WtW5JVK4EwyQfluStBfRJi9cDKP7Hu6DJyA1Zkw4uQpJX6TWO
         +Rwb5g/h1EKaEXJqLpOYuXgiNdTZ9a+UAh5tTpbxN0T1HIK9Aw02lnzUEon/p5AqXhpB
         D8+ISdXHwy2H8oJ+tT7yezS1qgZbNsGN//oBVpPhxS9wV57CexIJyQA0MO8dmkEBHqBK
         2gl9GsvJKwqEoyATRLge5J/veVJohLIhuptSnP3K7iqx/RsDOQkoEwYDV3K88wxfY3XR
         +EOBO8ebT6e4WtHSM62KEEueBI9VBktL6y1on6hEdiQUZhBlVmiUNUMelevLXCbQA9YK
         Ug+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303783; x=1796908583;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
        b=YriAnDXMm3kbjYT2CbZfpmedTOtnhZQ6GtVWSCI7x3svPLtUN2IwqGheEoKnlGc57m
         g01vdudBZ8OeX+l96RYb0ug+sSwatBOsyDTbvEdgxhAvcitkAUDCs2oKtddWIAP09/dt
         577WL9E3Mcdw+/wWpZ+AKFmL9vpWWGZ/panzSiodJfjQjdYori1aUzn62gWOiRKEX+OZ
         kYoXSe+rqUCrbIivhjk/vs/7664hE8saSgi0uyILy5T/YloKbRcTI3IyzFAoyiCx74fR
         Oy4G27blfOsAxE+LT2qNaGE+rC8LuBOLh4ZgH6ShuS1sLtr8LfmkD/sRP/ZGYlkcDJ+f
         QSlw==
X-Forwarded-Encrypted: i=1; AL+hErFZgYn0/CtsPiSXw7XS0Gg6AHkvx596fe3qs6hDDUPz/04NyMBicZWcs1eTtIHD0rEZ1k3sUFbNsuv9Gw==@vger.kernel.org
X-Gm-Message-State: APuU4Z86BQv15pDUC47+XLIfwe54saMKptvGTPbTJZ/aULS+0vTwnAk6
	fYHGL9iguE2E4rBtjy0NyzM88TGCytNvVyyj7QP8JtaHXNX/kVTkh2i6OaK9m5dqSFWXGmSnMF4
	CQtBIbNNiA/0juqXem4rcJldCjjKUc871MxX5U/wkKjqslXJUIWvIjL8OY7humroMGg==
X-Gm-Gg: AZFdTZeOfadm5coPVjO1jEXXC/3atlNebrF8M4QNO+Sn5sF+nAJwaUY0x+snJ8uDHd3
	i4L1ebtSpJjzfdR8pDRcPRduze2hgRO2uECMlxXcaeH5CtrhjnGh2f9qg5kk2GM21b9rxSJAbzO
	eS/X4v/3qIy6WjEqILCVHeujOdXiTGJyyY0KaEERou22su8THrf90NAf3polpOgMJNSoXOnswfO
	r4seuK/Ab5Ap2G4wRIVgdnMIghh+AJe38IAcK6i2b+OYnHjP87iey/OpF+iZjUzDht8u0XnP+2U
	7ci4CfltzY0iT1aVG/8PsbSUAwJ0uFNIcto8y2EzIvIpEM8e3jJ7p6TfmeJPr2LxXMdhOJUgKpR
	oG2tKTrFT14xm71n7A0DSFwbLdvCRxW4572dMtaPrPfqpiFq7R+nKOSoC2LvRKuJsYCatMQ==
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1252224e0c.4.1796303783253;
        Thu, 03 Dec 2026 05:16:23 -0800 (PST)
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1252149e0c.4.1796303782750;
        Thu, 03 Dec 2026 05:16:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm1313477566b.66.2026.12.03.05.16.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:16:22 -0800 (PST)
Message-ID: <96f0a4eb-8f58-4f85-a526-2057dacda8d1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:16:18 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: sdm845-google: Require modem
 socinfo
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
 <20261116-modemsmem-v3-3-24ebc7ed6eb9@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-modemsmem-v3-3-24ebc7ed6eb9@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b116ba8 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=5gv8d9sLQrmAMvluubcA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfXwqejvtHdobhX
 XYh3/fCKK8d2r1fc1sTu6rBzdTuJXYDfpH14b9msIcECJ2TVlipSQwMbhQklXutdcBZGGvH/h37
 6Kfgx8v0iBln0V73IxOpxmZEmGjE1S9uHotnAURTJy16a5buZaZO23d8TgrL8gt52HWQNC6i5jB
 xQ8/wZbD2TVN4k8GmFIy78Snl0ClQxR7dNXTc/UYd65/rZlgFGPjoHQKmK+q8BzmYurUgmcH1xY
 rVVrYgsT5SVDcz8x6jQP+hh1a2mRl0ctjVbaofgBrv9iB1oqsXLnsYYo3ATpnJuMBl0OigLj8C0
 wbvEWJZavnymj61/wiZbEvW1rN4FwSS3RgvfQ4MVfH0qfX5JUiwURu+xIom9FAuwhDxEBexCDL8
 y2opl9J3lXuJrexVtbu1Yp8tHYIu398SZ12JIEA1aX1WPTjHDAtVYndG05nimxwb6qMKWNoIHhz
 34npPunG3wPgEY71Elg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfXyak7kjmCBAFL
 +ff8g+DRUyJ6Ey3m8UXgV4xgpwaz6NSQ7rV9clx/7L+Cqaz1v/3qTCPMuqgmYRGSU2Ie8qSnyQR
 GaTq8vYyogwVRut8f3DYGv3FCpGt2Jo=
X-Proofpoint-ORIG-GUID: c80SCI5-K1Pi3qxNJoM3M9ICEG4YluP_
X-Proofpoint-GUID: c80SCI5-K1Pi3qxNJoM3M9ICEG4YluP_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030052

On 11/16/26 4:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on the Google Pixel 3 and Pixel 3 XL reads the SoC
> platform information from the first vendor-reserved SMEM item before
> booting. Add the google,require-socinfo property to the MSS remoteproc
> node so the MSS driver publishes it.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
