Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951207;
	b=awNTIEX7eZE5n9R9iJICrl4NTCjYephBehyFRd0YqMm/TWLZSZ0SzJ2VjuIobjCRpPbE
	 gswTMtwXUJsW57tcV8gM1o/dXBW6Ic7ErITqkiak+o/e+hZ2+/PuM+kJ8xZTwqhh5Qjtm
	 ZvOgI3NGBqSGxY5TPd5RnFDTzzSEs6Vk6xlIDTqOtPbV6FIoKl7yWJIiH3gCKBTLwdg/W
	 /47K1mYDkG1Wbnj5WTW1N5Y6gPSOyiWz9rwN3HbZX7kpPaok1arTA9+l4kYe2l4/GBBhC
	 G8dD8iCLAmTMh7FXVVHlja/iQ8Rlum8IatQ98woohaMfQpp4b8QrPr2zD2YH6IzXgdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
	b=0lMrlMBzKTDQDXj8mpsloBgbrGOTVzCXgSOXrvXNpkq1mA64WNR22e1/jh5pElUQSn4t
	 M+AkEFZLNzGz7wHV4ZfZVN5PD1blxq6K1L8xKtZsYShg3LSx5fjZs2GkOtF6GTY7Xpasq
	 yQvQuLybGYpTOYU0py+P4CyASrQiXqwSPqzpJm1XMLYzH/hqSqYvAucSCKQsM7rc6uXjH
	 uftXLeLERi2/1YQqT5o4sElBi96pvRRP6KXjrBQFWo6FX1HDQcg1RFq2TNaXR695IpwUP
	 b+oRJCYEaksxHDNxSXJ0JRMgwefPallw3OKya3GBwQDQ2PufFewu3K6aWfbVNq3FF2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+4JoxN0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dD946kse;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FD7606A68E
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18FD7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+4JoxN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dD946kse
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELRcv2350562
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IJ+TNmiYT8YvAdQWZJXADRu8
	RsAed/jdJLwfG/HL9iE=; b=A+4JoxN0O9WqPCh5Moupqt6mGRcFchwQXJreyrZW
	9SOo6DMq9vtY7vXyYrAGbylMyN7RrxWExoC1ZDU6b8G9gesUS7i03MJZ7ZNrPZoW
	7meC6CpnVQQAMNWCNzVBDgFDg/b8ukgwTeFYs7LaI0ZHr/AUvKnsUZnNjZMAWJ6H
	JedxHmksdspa41MLTS+/JVKkHscAa0N1WNVk3OcCDY6+js/2C0Y8PbHIly3g6VRd
	4bJliJUyk5yC7JITWNhx95M0/0QcS/BpRWGG3JmDFcN6FJ3bAQqb/5qoQXBg9yen
	klfHIdLUfMCzpTVwT4YVvYQvBn19mMyv7BB98+d7qWjL9Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnk748-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e82c0d587so119900185a.3
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951204; x=1798556004; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
        b=dD946kseTZ4piXTF5xjzjkyLq06/oNNPzljCgcB5arpd1wGjASMnBPEJ3N3gQjNUam
         ZNe4gXrEVvumipQIVCrC1081Cv9KNCizOCcUueovlFn5uGjPZJsr0O9W9iGmJGNBwjaw
         +we3cM+j8DKzPZrsw6dGUwshgWzZE1rRsMCu83hSCNvG3VulgCrQfSnjq95DaEDIcWmF
         lFTjKJ+tVY4JJj1NFGbTNvkusPbKmr6UZ/UmSk0mCw4p8+PJdElV8kq/yeHoF65uD2UG
         Tw9XPvECuHgGzV81EF5cMtagQwGNzkSFzvo20JZZIbfDVJmkt9d/FASA6+DD3CEBMvnw
         z1Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951204; x=1798556004;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
        b=j5ZfSV+ei2k5rcpwjO7BfvnRJ6OT+LMeCGMAmbSmDJ5hHcmvkofHu23CIMmau97bzZ
         02D6mY4ZERCuYVvDWCx9VY+dVIS5keBBbq/CQapR91n95HY+uwnggwyq1Nnxe16UWX05
         3khc1UZmPamwADle2TLPawLlG6rN/ivUXeri1JFaVckQTGu+OWGwnRwIWA5RUnjXP7lZ
         W06V5vv8az/eQkcQYNTOXqhklBYJ8ozA90495sSquaABJ880IhwCX8MVs+WNqxm2X3S5
         lgeoca/fbAcK8BSSlA4KgTbOWiOCfEfHD+P/3CHJ8m/XdzCq99R6Q+uAbDSeTIvOp5oI
         YhxQ==
X-Forwarded-Encrypted: i=1; AL+hErFvuI/ubSvPC32psOS8Q+DVsq3sa6MqagyRhlGfsxlK/VcbLPmdF3zRNedbwmwun5izy/7n19tGLfcVnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpWFl9pCwxUnJqgZ5G1VGcM45zsi+GYpZjRWsGlqa7qlSrs2oz
	p8N/NqPhjn+vLOQWPQIEqo76PUlJW/m71SV3CAfxorJhkS2qwya/WdxrJm2RjroPL3DWedlxK3c
	9jnlrfNSnPDcjZIXEvwySpSTIpXgPMI6LYxGdtnUJR4lX6m2fwk3fiDYfOMoc66oOdQ==
X-Gm-Gg: AZFdTZeHmobOv3wKb2XN+yUWKOsbBaEQ0Rj4xxixv9eb/LPYjrxgL+JNujUlPMHGtOv
	3cXuQVv7HLHtYj85q+UlFo8CP6DTxrGkSvDKAHVPh2fK/NLf0CDEnSBGt8yKeLyt9I3OMU3WWl/
	i/J2mU4T549BywL9OUfi/d6dFpzqlBihLJqB0gQsBgZfRmOmBwY+lRaswHgIbmEXxnRj1O394iC
	zdJW+B7+7kgve0EXtW1pK7FZ+N/hBwSdiiJ2F6dHFV1iifpJM577kd+V7RAEf7EpVQgfW7eL0cr
	YTeUoz/tsaF5zP8g8fnCHMwliovVAEdXsdEs4NEn741ceqQREJ/n6Fc6AS1TFMbmEIR6Y7Ru5MF
	QtPE0utv0zlnPhXjtJmYNDHmwfblAXM98Ptct5k+ntMvnPir3uyaMRtmDQXyT8hC/XFIm3r5Dh+
	Lp8qJp0cHKnnyF1KNcbDnKNE4gSjF8oAzCSK4x3kmpU1T/RgBP1rMd4EwmdOZcbsrKeMqb677v
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id af79cd13be357-9562c00417amr396874885a.22.1797951204354;
        Tue, 22 Dec 2026 06:53:24 -0800 (PST)
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id af79cd13be357-9562c00417amr396867385a.22.1797951203846;
        Tue, 22 Dec 2026 06:53:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c591da08d2sm1241272e87.19.2026.12.22.06.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:22 -0800 (PST)
Date: Tue, 22 Dec 2026 16:53:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
Message-ID: <q7y4qzjnmtl5eopwskgzhrlwfvumr2igw3pmcyi3s247eu5qt5@6zwix2rxd5lx>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
X-Proofpoint-ORIG-GUID: DVlsrIpkg_t-P3n1Z00ERXQPKp9KphBV
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a8ee5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=09Yf6ZCghIuzbm9d4P8A:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX8Z3/FKijpUmS
 Tb0qlOgJKTKJxFJmQzV3xmFqcKqV7GB75C377x61n3nyMZCkUSLOkht/NZfvsxTeEzTEuVk3PZY
 /vHsFimWEw2nc6+Cjrs+b4jirxXVtwM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX+zAbcFjSlrHp
 rt6WBILMwckvx9Sstwr/HaM/48vx26Mm1H2uQW81MKJpf0vSbLRgsY4s8zdALMeejRbjvToguf3
 hs4EcPQj/rRYk2+Ls1ArLFVPvYu3uTHsj63Z82G/GVGUG6hIC10lP6Bsvr7z9I4btlSgVhL2MD9
 u4klZ2bZG0y2EYgNqK+3KyUO950VG5IDZkqmT6MchFRfjXycOtEaF2sjR9FD4HvqWQ7mg1/2ECr
 sLSYDlWok0rsP7DJejHM8TJwcp5RnnSLT3elgrnlJUWTY7463YjtigIKCwc6w2V/m5ulpSBqNbH
 nW7lEMg92DJuIZ8679SbHN+nUZmH2+mmvjNtSfcJIIUS2I6Wd7snL8cIdSkihz1RoVdRQuYuUzA
 VIiDSLDtHr6yo6WCf/0u1BtFLB023N2Yyv40ezsunGrDBKFQcCSy2XYUuB8Vg/TxTP8bnaEvlLy
 3J990V1Uy94B022M3Lg==
X-Proofpoint-GUID: DVlsrIpkg_t-P3n1Z00ERXQPKp9KphBV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:21PM +0100, Luca Weiss wrote:
> Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
> and hook up the Pixelworks PX8618 bridge, which sits between the SoC
> and the display panel.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 104 +++++++++++++++++++++-
>  1 file changed, 101 insertions(+), 3 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
