Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117500;
	b=JHkklI09oN9kUxNBUdVe5YM+eaV6V4WgQTuxf0g0n4KKafFrvig2KACrMMxTYq3989+e
	 W7gljLgmvvdTbpj+NovWxEg/rgEOBGtT8tFsAUZMg0hCvspYLrSXL65AgjFwXn77l/OR5
	 woOkJWe74d01OQAd22JbdxfEOiJr6PjiLhZXEMWVzUi7yAuC2aYNgo/FWJ/WoSjyj5THu
	 5PzIlmtb1Gtijzdx+UEu62yz1waVbkVGeBWxZAZQIBPqB99Rzd2taF4/4asH1nxEp12uB
	 YZGvTCNEucQjgeFN5pdtO37fn+yL/bmD0FAo0Nyaoj+DD10lbE515Wkc/y+5dr+siFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
	b=RVcWxYac454vi9fTp6PlsNKdIOc1SEWofXnne96OojRi03XEOvGKAmfQgg74xxfLdIrm
	 aYigLBpLFF4BCiw1aBF3h3F/NMWA2+h7szMuhJ1FiMw99YlbK+0NS2DA9LAVbAepjNcoM
	 89P/25zODdCImq1qS65g1g5A3jdqnIUDArzpUcHmCM8GUIaB4Iq5XSDiqtn7qCyXZwUtb
	 J5/qderHT1dVgSAO4/zb8FveLVL9197gm7gTzOVBWvcZIbt8kJfDCaMMmmiTUeyk3gLIW
	 YkfrHplcFU2Cp6pfLTMZ05/jhR2AdK849rb0VH+yW4TH6UMMC1d7WuYIoacQbSrjNFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eeKfvOIS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6EA606A32C
	for <phone-devel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6EA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eeKfvOIS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIannB072465
	for <phone-devel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=; b=ZlXxUlnipGE+6lK/
	PMG+aj1O0Gffh6SIsQMvjMpcsx1jRro4D+qCTd75otKYLF5/gaC/fJtge+f2Mkvl
	zGQPTPWdqEpPKI/GGOtbKn0sVtORdq+Erp3W93nA5bRvmnCZ8XIqO+ddomdFBytp
	gsgwuGKJ/oSAlXoAcpSNVvGeTPeYE8qgO5fE8r5ldRpHE5+8KSczO0JZDxo3i1/2
	ACSmrzWm8AuCOA0T64/1Fhn6wYSJBdSkNSVdO2yfhYUv8APEXR2ORpxzHSTBO1N+
	mDhFywVg9Rp/X7uYwBBTOhBdNlmy73qcFYPzWiEnQ66ZxmPEBS0XxXq0+1uiSw0M
	L79rFQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhksm49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:18 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ece60633fso2809121cf.1
        for <phone-devel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117498; x=1797722298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=eeKfvOIS4o91K3bPoGrXq7lvsHh8lwHTVaXH8GRte4HTRZvY1/RH8kJkfE0zUUSqLY
         4dIvKwsegK/LdJEMRNUKNLqFrBh4HGBSqXoN7yplb2il7YCtigJN1sfQvpFiE3Z0D7jC
         Cqr6zQqkBRTE2p6uQRA9lTnnuIT5CysibgVayGXcyo446gbUaKMSLLtUJ/R6KuY429y8
         S1bK/JVkF09kzIw4WtPSOsJwn2ddzvcDHmaPz52bqHAEezG1SKVW8P6gWWeCHEipH9hC
         mAi3txSBlALSXXmDsrY6770SfVBWwA2HDXXbJJ9KiTTaxgl27gZiG2lXEGnrU6wQtLvO
         tjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117498; x=1797722298;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=acjD/BazVu+wADPcuy/2ZWZ00tBM1rhLYljS8lLCKrmzl+0/VDLy7w8zvTiI+4euZ2
         kQovfq6Wzk6A22Y2PkLBaC+AY01PlfO2YkmrYkRlIoSwF95RTTiarwH27wirvEUDgNPd
         c6x3FydCfgWBZkK44AGjaQwr5OTnuOYPnqp1eHJLehctATJ+5LsYz0Y1ZW6gVRCz5hcI
         IT/aeOUqKXPY/YLLJPUKa4u7+rkc1n8FwLiRhK25EKWeQw/5dfxy2bF8uolEdfhuhXAf
         k9wbV3QtYxEYUkMLViMFaffsBAL7H1YeYlWgqL3N8GDA0cxmngMlZz0+zKa7i6TUxYqd
         tZYA==
X-Forwarded-Encrypted: i=1; AL+hErFNK5sVHZPA/bQ1jJXiZZJ7B2nBm6LM8p8jJD9BXu4QALUypSayKzm2Gxd4lPhF5v+QeORDTLqvq+P+tg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/uPG8BYxAFoSDre/gv1e9kQR9UBwiI8holPcE5SFOMEsRCT2ZX
	IEjwYBnotwWSWhNo6YjoZaEQavokgxVeo/cs4AIn1elmYvJQIUadnYSdUy4t3QH+RrxJFxnrxog
	GFH38F5LOpa/wOq+q1Axz6prTtjxtzmKBPBW/Uj5THdzgHuZeN1I8CjCBtZkDjLBqMA==
X-Gm-Gg: AZFdTZcMj7lK6j+73l4/K0rVK3KsXBQ2w3NkFPXpfXYyJ7RiTNuaWPUJLos+8M/DpAk
	zmMzc+8zqYtf9NhAtT3yjJgwB42sD1bvWbutMl5ViznxRaO8BMr+tgibp9B2AbCq7z3bZLoZPUe
	LMjBOLpsZVmBY4CU/2/VVzrWyeLLKGU/Cp4FsWfPZwgZ466IJ1mOOGYue/cABF5qnEXctNhiQi5
	EOeRrL5ekqBm4TISJlzbjokYMKLgdlTO5+g+C8UdzMvmjZ9szQUr4XBxtKl0aIHldXhEkshmkbX
	UTwkitb5P4mDK0+9/DUMYTkSPNfP140LTMhFoxY+80iB60m10oV5MRPdH4iP5IyXuknAmr8FB1T
	6dxVaUK6jhZV2/grQQVVUzPy7WcZ3q8Axz8Vrt/TDNCo1urxSBkh4w2/VkB7E/PGGgLliHqVz9l
	lH+XDVDNjL2H7Pco4p4BVtlxdSn9j0YIypCYK8c3KwJjxACMiF/phTrImTPi60iA==
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004471cf.5.1797117498328;
        Sat, 12 Dec 2026 15:18:18 -0800 (PST)
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004001cf.5.1797117497879;
        Sat, 12 Dec 2026 15:18:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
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
        Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 0/8] Add Initial Support For MSM8952, Add General Mobile Shamrock
Date: Sun, 13 Dec 2026 01:17:40 +0200
Message-ID: <179711279315.3092400.272934749394255256.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0e7iFQVhFW43
 luKibc55zzH+ID7waksL/riPsrfrohw7TNdk6czHIa3QlXtEvcuPV8Dc65PubN8AH1dv3t3M6Ql
 Tzg66iRtgcQCqfT6jkq4wJqaZnfA/kk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX5deQH2TQNrOs
 z5J1A/2bnRTQP8tbyVJOfrHNdYP4IzD+ly2yKBQJ/8qG9rOXx43UbkTP1DsWqqLwHlrmbIdSzk9
 hVluhvtHRT7FWnWhsY4C4cpjdjGG2HwZjj4hWI/tVtJZfrduQcd95zttXTVVouIlYumDO431Kb8
 7rLf0YtKQ/BaQ+igCeMe9qGEhmL+kYGcCShNBotcHe+voATtYGkf2tuvVGh7CU7+ws/u+FWAf6f
 +UqFQbMS4KBxL7XbJRbIBdAFak+61rhH0sjcmDyDl7GsHqc3lDKwHqj5Sy5vKvE7ej06imL4HxN
 2smaQSfDpx/tORC2MMYBYTjAALPWHD71prGeCn8zXzgEX28Gfc+Z6rsTyELcOqAjDPr/j3KC3pq
 SPzy2GYBWxU3KJs/boDWMNjV5EQacmHVqA4XIFzpMxuB3gSDdA7W3fluRUTiTj7+iqy75PzPI1t
 bMIRS6D5nt/3F2zJOpA==
X-Proofpoint-GUID: QCFKRNa6nHzRCEX7Hi0QqjiclB1dzfDE
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dd63a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8
 a=wl9-AYqYUya4xyHZhrgA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: QCFKRNa6nHzRCEX7Hi0QqjiclB1dzfDE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 01 Dec 2026 22:43:42 +0300, Muzaffer Kadir wrote:
> MSM8952 is a SoC with 8 core cpu and Adreno 405 gpu.
> 
> Ported without uart connection. ramoops and usb
> mainly used to debug.
> USB is not enabled in this series because it
> depends on the not yet upstreamed (and not developed by me)
> pmi8950_smbcharger.
> 
> [...]

Applied to msm-next, thanks!

[5/8] dt-bindings: display: msm: dsi-controller-main: Add MSM8952 compatible
      https://gitlab.freedesktop.org/lumag/msm/-/commit/203c14dbcfc1

Best regards,
-- 
With best wishes
Dmitry


