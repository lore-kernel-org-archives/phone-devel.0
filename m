Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951216;
	b=K9oArio1xCIVBt8xEOYkZMr9SYArP9qSRNiplTSVIG4DRsMfSX4Lbs9jGJVOa8Mes5o2
	 4RX+QXAfJjUorBuN41JkvBFXJ3+OQlUAns/AgB9BhhKxp7EFy29H090VxwvlGuy++z59o
	 6RUWjoPN6bmQwp19kMNcyHGZXxxjGpFNQ/a05K5N8UF0img+8NtU4O5MIQOir3VNNxapt
	 OLxF7r04NsCiyLTWG1Okcn63zS9U7hvTe2JWbCSoBxF3aMVU6Y+t6BdWZJLoOph4/vrc7
	 LQjSTjC7mhrFjiVhbgjWYO5PsUUKXDDvIpXiEh8D5KXf1i3bl9dAWtmcd7g1kxs8HDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
	b=mLxd6A17hQ5O0bu6Idi7rZAXeqnsoB5gb785mV9eD5DiD3BpqCQ2TURc1LBmO32Jjor2
	 r9rERF/0h3wxTiwIJl+8v7fB6Q7emteqSZsr03hW0w7uT683ST8tMY6Yx0bz0ek87e5nu
	 FdcYf4l4/o8gxs2NQ6BTGCSbIgsT4NIwl2exaIJEZNd97BuUro+jLqg5kfsNKvN2cbzEH
	 wu5i7tXMsZ8BZl8inUpjVAsQsRcRFhKdoxTvKJQIaTcOzkG9YElkOibaWsquNUKSco3kP
	 lNXfp2r+BVhaQGE1286SaoiNS6Cemgb5FDhThj7q1ITNSvAe9p3kYHv6hJKh0Xt+TNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T50sZ8qK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e+6fDcag;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5674E606A337
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5674E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T50sZ8qK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e+6fDcag
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELNep2664858
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tuvlMJs6APm6eJWNh6dqYduw
	HHku7MR9K63QZGqdbnA=; b=T50sZ8qK3ICdv2NttM3vSp4CpNFvvJszV8lEI6e5
	DitHt1F1bDN38LC/+iNDufkMaoWA6PpRDbLEP1QxGrvDMkyapQdHXfdCJLpQf2Sy
	c/AxwFhZNoeG0Qlly0o9/nlFkkGUWCZXIv4b6xJVbdO2yQ5+ccOr2SA2y5JQvg7D
	rgEVWIhYncyPCfjyoM7gAn6OusgEf1FFvg1uy/1osdAxHfBHgQkNS5AkFpB4ceOD
	gMZxwNbI7Abqaj88pyLKxIvk0+l6zWrZdKkRo4T9NrcIBW0waw5+c9eeLghBhYje
	KX0nSbE+cRiuFxsEurgJ2GwznyZ9QkxS/FdVhxE5dd0lBg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr308nks-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37d7so184195885a.2
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951213; x=1798556013; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
        b=e+6fDcag2rR0HWiST/Kxg5e+pisqGlPkL6YkOVeR6gfut7wrs5Gx1pw/q1HuqWwut/
         F4fwgRJYzNw39Xo8zLn0A/MCMamg9E144Mw0A3iFbo5hYvv/djTrE0n1sSp1niTYaP9h
         XoeXQy2o5FhLEspIIuenxnPxMX611xMWllfX8YCBYSaZh8KTKkiZGs3QHsAlFVD7LDr1
         lY20DVi88E/8ZwzUH5ARxTtgCVc6M1YPDhATkLJhoWewAJdZZUYxXO4NERk5Lezv5t8S
         U0SuTNgWZDT3Y3958E3G/GO9qSYlPo1pyJ7H99yOFYEYN0xSjKpW5mztCWWs+b4b3KQM
         wBng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951213; x=1798556013;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
        b=1eJ6hGwa5dX3TRx8F9Z3GaczK1l7xP1pyNQcBGcYTerxz6wV7moUaSmUEytXj2IHoU
         fWxOJTuNihE6+KXAFZ6aLGS86sW86me52Oo1sAIvE/l/dXIvo4jLE5ekNO4XF2n04p7C
         Ilmaaq03/XB0NdtUMa2cHP+4IfW6oQme9+J/MnzkYP6zOG6K4oKGeH/TuWCtrMqrnmWd
         3ugtkPwGwg/v8RmnhTKZnLTviVqvYs2myw3cbccBrOkaA9lCF3hGINJralyZaXfEciLi
         pVZuGWtXwFd3WwfPRkhK3AtcXmBHLrQrXewql/CpcaN8AiuiuG1Hd6QCW1TdL8/KDJeU
         T62g==
X-Forwarded-Encrypted: i=1; AL+hErGat45XGEHnIA7Im3Zf+av2MkFoDWExy2Xo4WcC+/qMVSNZER7otGT4tRupEu4rRXujeTG5nNBzDgHnwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFagx9hO+7aARVkYyhnYGzNGWX6/FWtlx7xnpf2gzsWlefE58rG
	THKax1r9zzYAmwt+ioBZx1JokELFmJ8tONlPXO+Lml0LB8TvTXdr5jFSxOHN3UgkfqV/ldpBky8
	z1TALd8a9FZoPXkpTqe35gUlJ1E/U0lZM4eaAB7SxzJlUpS1ozRO5tm6vzkJOKO85OQ==
X-Gm-Gg: AZFdTZcFILzHd8XyVOHn20MjNMtJp4FdqGpvgZRYmD1Lz0fjRQXnSoF4Wo9M15dZikB
	NL2R/VoyWYxAu59uCRdrnK18KpQQHt7rTNiQfz7rxfc93fXLu4TUTos4RTIhyK2R5bnofBNCy43
	PmS1xdUSAUhX3YxehqK3XO9ikpk3CYidUTD8Ffgd1Ofmmn5BLjcHB7JWwzPEqbPA4r1IHsC8QM6
	gCb3DEZsqGVqJYNVP5rz9I/8F5SaKmeEBGjFQ03XtNNTw7AMhy3zaguyjaHzPqLRyeXIDr2J/2E
	9len6Kw6sx/9YJr5HrzfWhZpPu0oPCuTEm3bjJ9EwTHes/d9WbKfrUyhbsFXcO0q7OKnwUk3PxG
	Ah44IkvutObIU/23q2Ns87eU8XR3boDgY/h5Xui/fv87/olLkIv2pB3JmNwkdhsGMxgBAFxL6Ug
	oSOQvPIUnt6Hp+r23NvlxdK+HCzBWtEDxVzPosPVoBe+X+oK7J+iFgGgPOjcHRLsaXtTmBg8IB
X-Received: by 2002:a05:620a:400f:b0:94a:7a0f:e844 with SMTP id af79cd13be357-9562926436amr356089485a.1.1797951213586;
        Tue, 22 Dec 2026 06:53:33 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:7a0f:e844 with SMTP id af79cd13be357-9562926436amr356084885a.1.1797951213087;
        Tue, 22 Dec 2026 06:53:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm26247811fa.16.2026.12.22.06.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:31 -0800 (PST)
Date: Tue, 22 Dec 2026 16:53:30 +0200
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
Subject: Re: [PATCH v2 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
Message-ID: <hjn2pom3t2vw2tz54y5tdu7bozft7ixfrsaiqtibwbi3v2qjus@pbynwr3j2xco>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
X-Proofpoint-ORIG-GUID: 3OeTSSJ5wBtlk_GpqkKh6pEgqO0EcFgK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX22gvobtmiSQQ
 ya22dmVTHgxcQiJoviHRbP6jnvaRWmQB55OU5OaXu0IuWuzrihftOjhhO/8q2FwlBa1SY7bxN36
 uxXKo6udwgIAkETkh0q0uIVYATXV4pE=
X-Proofpoint-GUID: 3OeTSSJ5wBtlk_GpqkKh6pEgqO0EcFgK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX1/cQGUqf5BIy
 yjakyTSx0pYNb+rBLUIDuKsi9aWeacYbFLREKAK6OFEBSY62Fc+GJXvWcVEbCZZtBlQ6RciJ4wL
 djZvR6cOoKGppE6r63i2tZfAJUaQXcbiB7+qLmWODv75x6H4f9KT/7d+E9JwMYz4unsGO3Dez8N
 1ZMChW1l3cquuMOKcFwBcIJJpaFfPR2mw+PiiyKl37wGX5SqqwEbTtDEU+6QNaA5o/CjqHuPshT
 PrMitWMVdGmEFzX/Cz8xL0auuXuLxfm9TQEB6j/tRtWHalkmce5B28KMCNcT3Be3kNFq+T7JmFt
 7VQH/nsl0iVkl/BGb7UVh5Fx30QlDCDeyYLXXlcoNqPj1MP767NfpWnVc/pUXPRcFjT368a3fwk
 qptxI5rkovtORkQcdubiPKbenhlwI1g3FjJ/ohPBdck/F4IWvDPTHVvEihbrAGhHEZ4VfgegOzT
 zgrirk84gfRWGvNG6lw==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2a8eee cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=09Yf6ZCghIuzbm9d4P8A:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:22PM +0100, Luca Weiss wrote:
> Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
> and hook up the Pixelworks PX8618 bridge, which sits between the SoC
> and the display panel.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++++++++++++++-
>  1 file changed, 100 insertions(+), 3 deletions(-)

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
