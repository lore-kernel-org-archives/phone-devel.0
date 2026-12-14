Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252006;
	b=HbD3l4IdrDtMusccunfjrd+IsxvLQxWOWnoCk5JIAoMeu9C8IS6jLmJY5HBSF2O5dQ/j
	 BKMVQ8SeFp3Pxx7cIO63luIfQxT0yPDfkGWNcwYSgCBOLJkFrBaBoF6yumvP5ep/5YTbk
	 7LWoPk1BXkMj03Idb7N8I9nRBYjLmYnoF5yeND/SAefihoA0cy/aPqeEsgUWAAPkQhk3u
	 PZfN2t/SCEYeATC+e5eWJAxv0IpGdddKn+XALITEOhvtAQQ6FOkKnFOkB31RkLdIHhSKj
	 IoRp7hzu+BjSZp49x+cyOhiD8ybXm2M0PmIaqYY5u+PE3Yhf+BiEbBOSuFdTrZKk9GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qjrUfkPgNi04qyg6KMtqdVROebVC1/aIsnA/wo4kR2Q=;
	b=QdMYrb6i8CHTviOgrrvDNyW22r/XT1njtKQ7uoOuzwRBvbIKtNJKRQ89EVjnlBm/rBm9
	 pHQVUZ6FsereowhTJnFOpjpaTm8GoiXTxNbc8XBBNGl1A990e+jCr+WKbGMOQc+bA4bxU
	 7d4KX0r6hA+3VKqZSa0DIyI3ZDHr5gFQ9xoLFdJ7peoMqghECQYRRwNUGmzVuFaqVVjJz
	 Ypy4EKneqUxwd7/qT1JbzqvP7QHwj9C+z9t6lF/gte8bu/3oaZjk6UIeL3alF+aeENL5m
	 6FATrfpXslB4rWoyoEg3J/OgGHJHtfbW3u73xstWwa8qAsJzwgzslET0olZQt6ICaAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mepxa8I2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekN0QFZG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E90E606A32C
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 12:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E90E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mepxa8I2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekN0QFZG
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHIUa1197317
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 12:40:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qjrUfkPgNi04qyg6KMtqdVRO
	ebVC1/aIsnA/wo4kR2Q=; b=Mepxa8I2lhXlABSAM3ezbTiDV2+iP48aR86Ghmxx
	lF2fMOKi3EI5g/lrxdA9Q8zbozDr1yWysGDrTIQRNyaKSCGpQGg5yJe2ui5mfldN
	4T0BvPBIpF8PbyJ5y4jEJSRPqylc1e0zsfqH5biLpNLMlFID1VcBqcDj9AD6OIfx
	L0q+ZBe1ztXkiNAJoMYXUua+KVtWkv4f5i31fxT3N1vpG1dRzP7FzdhA0D5Pdi7s
	oqwrXot5gyiwwECiPke8W6k3SIhrsqsQBr74UUkyH0br7aMr3wdJJko8Zfn90F57
	0qOcP6i5V2WrVtkmT+bEhxB0nNZXOF8cJiwWcGhRQdunIw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8an5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 12:40:04 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923b512be02so47662016d6.3
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 04:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252004; x=1797856804; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qjrUfkPgNi04qyg6KMtqdVROebVC1/aIsnA/wo4kR2Q=;
        b=ekN0QFZGhShPWuIpJDtgRWpK8chH5kry5sGRI2u83k356gu5tO14XOULlMLToJdGBp
         DBHG5xHYB0n2BKE7LiU1FEw+48St1w3EyHS0johoM/Jbia9u13x4GONJT3KKVT8Es6AB
         7l1cEVyXsqnybc01E+UvqKYx+mRJOfC7+TrLsFQnvh+OXQ17lL3ox90nq4zy/Ft8Sjdg
         9YHWGLZ3TyuMpIky4DxvYxMdf6M8fhyB3/j2a52F+MKuRf8lAMC+yzhZQ0n17+H/V9Y+
         Z2jK1H/G3LOnEzIumUWTBmNuhVjf4UPmso0SOrbg7vE9CFkNJwAB9oNGjE3glH0g5Xjp
         OSDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252004; x=1797856804;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjrUfkPgNi04qyg6KMtqdVROebVC1/aIsnA/wo4kR2Q=;
        b=mntQYJEoDTTWeKHFxHpDDqyTI9AWfRYuU7YUluzrkxxej0R8HPXp3DlGzPF21GnVvT
         pkxUji/8FS7365C1wLAygrhP5iAWcumGEgP9RuoyjnkIcZDPL4iKeVGspAV4oN3f5t6o
         dKwgbPzT6gRte9qu20e+zPVkDIpTNHmEIlV+I7eRuXWh8V5k+ioIajEwlEMDdYwQgR5/
         zUqSH2ye+RYI16vD1ni69XjuJ7IhsMLk07kFuLAtrpmC6tlepqiZc6vm3vK4qN1Jcugv
         XCulxC7wqpKaSsyy7PyMaayGZORjiS4Csg6AWINlZdSBiwYjQmtM07n2FEpXZNrBn75q
         WxXQ==
X-Forwarded-Encrypted: i=1; AL+hErGDZ5QMcJ6Y0Yka50gvzpWY8PAs2PPTkr72lId3CeNIPo86Xil/TjFUfPxplDMtoGlWgI7kahSOAXKaGg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+AsThT3qAoWxu+HBjGG5meddWMtXJjjv83miIbgw3ciLoKma3D
	Z6Q66aU8SOt3yunj2E6KG9fRibZYQHPu/Y8Er9ki7xwD4bLpCfbsisSePEucNSVLYHCucNZaqCN
	KeKIln5lk4SK1XkIqOqyRNVyueJsx6pAnUz2E72XacLFf+AbE7sZdULRYbNmuTq8vUB1K53DTZQ
	==
X-Gm-Gg: AZFdTZf6whGYNDmWLvrT0NoOy2C1YLg8bCwdomooDpaH6UKp6aOchSuGSIoMNoLWRNa
	JorRP93iLzqnIJvGD+RFULk0HEff9r+mxQo6bQzij7qeifGKMBkxuoKvU8DcyfKDSzAe9vW6np+
	n5b8vxIstYl+9PIuSXOq7uvsXN0W1sH6P8CIKsLMFdt5W8yH8gx2to0TMjzwZ8JDKvPhrTqE9hL
	JZcR7yZiuBrv3Cpu7+Z/YIEQxAvLtxH7FaM979DVvuWRrrPFdsDXxF4jQU/+DBNs4uiI5l2LFY8
	TkPuwzAfNlWZ+Uq1H/IutEs0ekPbkAO746fgtGNTC+xyglKPZ9+nOmjkBX7YsUhIfvO1Wj0DZAk
	+oOM5Bd9ivKM59vEAE2B3S4zbDv2hUVVqrEpsak6dKGYPwpvTW6z2p8fNjbYQm38VJaJzEwoN
X-Received: by 2002:ac8:7615:0:b0:560:2320:8ab3 with SMTP id d75a77b69052e-56023209307mr32368671cf.3.1797252003009;
        Mon, 14 Dec 2026 04:40:03 -0800 (PST)
X-Received: by 2002:ac8:7615:0:b0:560:2320:8ab3 with SMTP id d75a77b69052e-56023209307mr32368241cf.3.1797252002249;
        Mon, 14 Dec 2026 04:40:02 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13c8dsm1347884e87.5.2026.12.14.04.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:40:01 -0800 (PST)
Date: Mon, 14 Dec 2026 14:39:59 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Align battery design
 values with BQ27411 OTP
Message-ID: <czvfnrzl4i3cet2tygepo2yapfbu6bzkktoasdtxjdahthezsn@5rgdvjuu7esa>
References: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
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
In-Reply-To: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXx3hWOrS9nUe6
 jWODVID3/CQnr/82y13bC8XhfGgDBhfCg1WbqkzzuiKpw6uaB10Wv1qCS8fZZe6LI0BnRzy14qV
 jyL8yFwMG6uqrmc60UEggpHliDDD3/hSh1yPAYE6aCdtS7SGEnXtvz9GCDRnbh7RsW5ne6FJLr6
 aJuMbToWEHkyO6y0eWWer4xDTVjJhZYaTARcEgZuO1Diwe+VfoVEMuKEcwtxv77TQ8MTxNZVUOS
 ofmJmmGKSKsfXlhj0RCN6QrFxNNYsZuuYXDR0KnjFGCzL1Rzh2ubSKbKJfDA0egzgG+U2+T+ogZ
 3wDyVid9/GynYPfW3YpQqnZyjkSWORfENCZbsF/ktH8ooJ2lnYC21wGISjmNEm6hDGzVUcx/hgb
 PXL/TTINbfod8bxJAfOfCnJoaK0enOyojDFhPOmLd7HwWJjJN8j5dwoLwsTdnk623+dE4LsM+Fm
 LZo/akn6u/P7eEb95fw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX/VBHRcigna37
 IHX+dTvCFEaOl6tCur3RhpJZl9YBuI/4oX6+51EFwp/gkUOaPzUn1TZrb+m+mC8AJ6O10hBgxzA
 rkbFbTRoaC0uy7sbhd2OBi8fMshPVOs=
X-Proofpoint-ORIG-GUID: eLYg9QZgdAgblWdC0mtvrgEU6yTcLxlF
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fe3a4 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=2bIBg2SvnGtnxbQ5LwAA:9 a=CjuIK1q_8ugA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: eLYg9QZgdAgblWdC0mtvrgEU6yTcLxlF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 21:33:34, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The TI bq27411 fuel gauge driver expects both
> charge-full-design-microamp-hours and energy-full-design-microwatt-hours
> on the monitored simple-battery node, warning on boot when design energy
> is missing and otherwise reprogramming the RAM-backed data memory
> (Class 82 Block 0) and soft-resetting the gauge whenever DT values
> differ from the chip's factory OTP configuration.
> 
> Dumping BQ27411 Data Memory Class 82 Block 0 (DeviceType 0x0421,
> CHEM_ID 0x3859) over I2C on both devices shows the factory-calibrated
> OTP values:
> - OnePlus 6 (enchilada):  3240 mAh, 12474 mWh (3.85 V), 3200 mV terminate
> - OnePlus 6T (fajita):    3640 mAh, 14014 mWh (3.85 V), 3200 mV terminate
> 
> Add energy-full-design-microwatt-hours and align
> charge-full-design-microamp-hours and voltage-min-design-microvolt with
> the fuel gauge's factory OTP values so bq27xxx_battery_settings()
> validates cleanly without warning or overwriting the gauge RAM.
> 
> Fixes: 12dfb002ca01 ("arm64: dts: qcom: sdm845-oneplus-*: add fuel gauge")
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
