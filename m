Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797154241;
	b=WtVk0mmgDpauSHJ4EvsAaPYMhEsE+h0Z3XlswB0oUEB10aPxmusFp61rI7Vp4PPil7CK
	 dRN+2M/sCjaCNxugD0A+s+oBK3v66QFZVfYWi51c5A/UBtsXqSGkzIZ7FhC+u1HO0vnay
	 RMg7eQpU2o2oFlCZTrjHg13KaMDS4j6dy/cnGLHgy10rPklW3qnGKIef0kLuni5gjLNTI
	 5BgGRfb/b1Jtx8Ik4vSkXCXUsHX6eNRDMlLzJ4f+fg/CgDvq8J2G2sjs5+3WKOi1TOMxH
	 FJERiIFladxV7LBeOLewO7Yho7O6Rn9jXclq8cSV8QAHVjsVto1QdXp51E/QAN1D7AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=;
	b=bUg5hOnbmCAwHRlekPocERtPhRp6vOCnQIO2ePjAwDaOOWAkg6+SwFhJACo/+6GvD+/p
	 RsKzveBkWv+ZZ5P7YCg4MUNoJ8Y8QZCHcMDPTZe4r1zmIcsfQQGnAaK8LHy8LyQYoVFWD
	 /8PiF6Dd6twTCdWeq1ALwIPkaLRejbJzdIJt3PtBn5gP69l0+zeHE+YXXhABV6+TRdi7k
	 o0RiPMpa9rGYTLoloE8djJaUq/Ge5AgF65121ZQfIFIc76gORbn1JnsJqL4g8taG+stKE
	 FmIQ4Jd0zRny/zdTlAPgrzSyA7KKjLfo7jUntDvL6zdFkaEMzh7GVsE0W5iKCb+Esfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CtB4FEUl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krdXZZAb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF3B606A329
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 09:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF3B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CtB4FEUl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krdXZZAb
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaYYY864859
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 09:30:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=; b=CtB4FEUlAN0EAtes
	Ig3iDoqL9qag/9/lzQ1WuZgd4Kd15UQk2yEcpWt01QmPqDI4RwUY3Hcc5FTaNyy5
	gfSp4NscqslrGmNbIpi2jRuODaDsR5+suTsu+bcXWQX+azGLJs3dEXie1+aTSKWO
	vYu+mT16KtUwQeOhUWmx83LQXkUkAkXMogmv3dxylLB1WCad+TQP9Iq6+QTWYWUl
	qX6TS+ix+58ttByc6MlJZTYHVek3FLvN0dzCLPB8UxLXV2VIJG2c1irJ8TEXZCrV
	9nPgtUr/+iiFwb1GBS3/7AdiwM1iRXGq2sX/JTjpozzWXDpK322y6PWB3gh8iEsA
	+2nTIQ==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykvaddr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 09:30:39 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c734afb8deso3436187b6e.1
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 01:30:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797154239; cv=none;
        d=google.com; s=arc-20260327;
        b=p9vpJ2lYWvJk23sClvcwvZnUuLnGIPAOBKJzHx4x6VLCjBsWqMmXv9rbdwWaqlnJKY
         shnAmE7n0YxcwkNCVvBgcyW5tcZz4qdnhtxKG615pu65wHqXCtypT1hsLzO7rHOEI7Yx
         yGfbFLhRJ0tnbpkFpZtwhW9EsRYMu6Lxdv1FOOsnZXN2EV5Y6a0Q4UeF74CMsGYrOYtj
         jG+LMsurtF29nejlYPOIVWDEuoyLoG/511fH6b6PiAqrUl47u7u5K6RZ964vqWZrlVKF
         1ysNwZCVG0kMtNNhgjEFAZON44MnLChh+q5GPkdfpB1hNZqdEmiUe94Uq1dSIc1/4h7U
         Uiag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=;
        fh=OsP6U5tpGmFht/HbqwaHz5sE/gH/0k/h2PrG2k4z+UQ=;
        b=JGBTvWoW3XMYspnzVTso0/eSMIQf1TN7Lpp4Rb2Ps2isdrTu/f5PMPtfPrgtWmHvbe
         Y65yFDC8IZB/ebA4XYdPtbcNxaNtr+t1zQkPhPiVOgZrkKpVHlVO+ZJ0B6vV8e8toQcX
         kORatfLEru/3ZF1Xisk0kpH0cMcC5KtEaqUDA5oS8n7gBq6p5E67WG5zlcHbK5mOZ0kD
         kNnRRsPxEFJ1DkRC9+YTr/mjaH+9g3D0CxEYnDRHuRp0nKH87XBhduYrB7xBMkhP3JBr
         YsXHuZlLsebkVNf3hnto3fyVvAIg+38idmIZVW0lVxOAUnejtS7Pzeco2JVwfVTBr5sd
         Aq4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797154239; x=1797759039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=;
        b=krdXZZAbPwbVv9zuB5A1IQCL9bL0WdysAPBbHoDRfBtQZaULtbbNcVyeOpRxggqRua
         7uaUDaVoDZKOlTTyJvkEv6nRrg7L1Lomm0f7kSBoED8NSnoRFCBU529FMsfoP2C2Hqhi
         6S6T3LyD15VijbleOqWZSC18dBDlwD9B3Uvp2z1psOE+n57vYyfUvz5SfkM6UuCDT9RW
         w1Kofr8akwwgY499UaJSKmGfrWNjlgZaQq08EAiVWKe7K/OFsKBht0N810hvE2gpu+jX
         qc5qFGw6VyrkzgpWwgtMYvXsfvSDIaumarkR331GPQzo/lcrsC5mfGfHf/CLyL8Kpume
         fAhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154239; x=1797759039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=;
        b=CO8RzRJI54L8YXCdlMbaaqoZmTVHtpPWx4QNKJzr9stZIebod19raCNY+r9sTL7CJE
         ZnYO40UF2160GBASNkG/Z/8eIiVDNjrCyNL3P4jlCFgkxKJtXlX/Kzg4QlxtCR52vexy
         oR7HlAw/pIAD+LxtDllam8/II2QNp4adRYqtvbFguefFr7jiNHK8+9z5Mu9ZVxrgyWjZ
         fDIOSWcPB+0rlOm0Qk/kcMqvx+va1TrX9lQriKEkuMwVFtrHwFAspKnalp/kKduPwq1m
         YTNUYqR4shtz/zc8V1jHmIJst7EYn8vbakbXhLjmDusKs0b+qepEQoAA2Ppn+6wCyNO9
         yLYQ==
X-Forwarded-Encrypted: i=1; AL+hErH8OclzALusQa1p02HNCBQU4Z60Pt5CgSwjyzXT+qdqsLf+XrZh7K4t4o1C/Ak63qdkWqNP+6ycnGl31Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9uqoOGlu4DLPBpSIau4fGIqrW3AC4EE5o6B5CcmZOF4b09J1yA
	siTfcTsrBRQB4bEUz/cwt8Uo9AID5UieT6NbPTKmN4Q/HCpukqk8usdDQnGoujZ8eZiI/glyDIx
	Jdj8NF9OTUws6333hZcjcQJbbzMIt61Yt6IFYjlkKvWQnXKZolGUIt9ii8PN/tRh07bXUAe0/rh
	88ErxKYKwq4yoDLKYq05KIiZUno/+1MAcDS2RoTg0p
X-Gm-Gg: AZFdTZfpwCaRSt0UYLSKYYS9YZprvZP5OjCHQ5vxEUrNuBfir43HtuVb2TtH677fVQk
	WOLPVIzo3VGprWjd6NkhZrCViNsMznp70aWt42wJSkYBV6Gf3fp4lvTTLoxCvEElGXBzntAGCN/
	eT/m1idMVMkojTm6id8RIHFM7E4CFnEyweEC2R/5pfiR9Z8VAzXSHsna585QS5Iy9Lm+CZAgfOg
	UjQ4Y9qxDt0kPEpEbw8Sv5Z+L9oBiRXdWyASaDGmwOj26GcZuh/80m/J/IoEM66Gi4pcWcq7znu
	Gphar0i55VMV4VM7zfYxO9Phbpj3U9TUYDUM9t8=
X-Received: by 2002:a05:6808:c1b9:b0:576:1161:cfeb with SMTP id 5614622812f47-57fedd1e135mr4161551b6e.66.1797154238800;
        Sun, 13 Dec 2026 01:30:38 -0800 (PST)
X-Received: by 2002:a05:6808:c1b9:b0:576:1161:cfeb with SMTP id
 5614622812f47-57fedd1e135mr4161527b6e.66.1797154238404; Sun, 13 Dec 2026
 01:30:38 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz> <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
In-Reply-To: <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 10:30:26 +0100
X-Gm-Features: Aa3M54p14iLGLXklkgv0xuNpdKSb6_Wt6tvPpffz-Pzl8Wlyk3BhpxNo3QNGoyA
Message-ID: <CAFEp6-3++EhtcvF2w-7tbjCiiURaU1HVDLf_ZQq7S-xW_gisWA@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: David Heidelberg <david@ixit.cz>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Allan Siriani <allan@fatecpompeia.edu.br>,
        phone-devel <phone-devel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzNyBTYWx0ZWRfX+v15s89DojjT
 JrVcq96aEWBXfZPPtMeME6C2CIrGPwXxIgrdFYk5YgyDYjwArR+Y5Z4Cp7RAFtBEw+Jel4tCF1B
 nNrj64yw0GPs83guRXNYkIprRsv74QA=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1e65bf cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=R-VElGCreOk-GbRkLUYA:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: ZS5BrOQr2WOBhEDv_PX5E5mQrXpxbGOE
X-Proofpoint-GUID: ZS5BrOQr2WOBhEDv_PX5E5mQrXpxbGOE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzNyBTYWx0ZWRfXyuorq3hxx47R
 pZ89a7CZOJr/+AxHu1tm/c2oE9RRKXIoj0zn6vJ1jwNcjp+VVaYZSasRPlU4Ug2acFnGvqJTCRy
 yKhUP8efkSpinrRhnl6B5duHBchfmFJngdafJca9HrCr/xMo8ECHd+1Oml92e/2T1KbQ7DGvyXF
 CfOWTdxNtO85kXmzGd0X7YuCPoKEmIwikLbzO79owHbPkF78BOSOmropVpNxhj0wu1iH5DbLywK
 ZuuA/tQqCgx7o5DXFdKCuUbPwRcDn+JHYwpzgvJuQAsDcwBUmD09/jecwxk2FN/gn0sH9quQ1kQ
 44IMgfQiGK66miqb2K2Vz+jRHxZDxfSN3eNaRbwvENt3U2irdm0SzZZ7Hc6SQ0mehDD9N3neBJf
 U/XCQfFv50MaK4X8+hWFgrEg0Osma9pF8yQscKnGFVilsiWFzf+d+y9pBoimF3mm9q/FWZpFYD3
 4ggGwIVwpKFPEBzG23w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130037

Hi,

On Sun, Dec 13, 2026 at 2:16=E2=80=AFAM Bryan O'Donoghue
<bryan.odonoghue@linaro.org> wrote:
>
> On 12/12/2026 16:41, David Heidelberg wrote:
> >> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video
> >> device nodes")
> >> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
> >> Link: https://lore.kernel.org/all/20261104202313.72494-2-
> >> allan@fatecpompeia.edu.br/
> >> ---
> >> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > Hi Loic,
> >
> > I'm afraid this commit made a slideshow from imx519 and imx363
> > (downstream code, thou still, not shiny ccs driver yet =F0=9F=99=82 ).
> >
> > --- LLM measurement and reasoning below ---
>
> Too much LLMing already not enough animal humps problem. Simple
> reversion is the wrong thing to do.
>
> "Sorry, Mr. Kim. You may be the Captain someday, but not today,"
>
> - Check the DT for the presence of iommu
> - Set flag if missing
> - Use contig ops if missing
> - Else use previous method

I found this nice/long thread, I think this matches what we want to
achieve: https://lore.kernel.org/all/20250102-b4-rkisp-noncoherent-v1-1-bba=
164f7132c@gmail.com/

Regards,
Loic
