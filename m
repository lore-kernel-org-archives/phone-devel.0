Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606772;
	b=dpoHbryXUjEeu8hBFEActE7eMPETlhyS+patjP9H158dMlivIqXLKFPvrXJXVHXz16lg
	 3ENHTBBWssf8Ahvxo4XrS2bp8lgGARML9/nXXpNn47GS+HZYBSODc2auWzMudf23txOJU
	 J67aODG9xbVysy5cOUkNX77s5v/VOpmOfD5btpOrlfGcyargp+q6ELpVnFOv4SEdMg8GN
	 HD5tbN/mpmexGo86WmQtPwWgwj2SoMvEIwxYyjXDET0SvMTcV5lAiOYkz2h74zV5SnVpy
	 zWig95qvupmM1BTyu10RZwDjWyMHKZAhnPBJ4FUrDdADyx1EjhzHlQBmzSmpCdg+96Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=;
	b=BXt7Z8DkqTvkf0DsUm8sZWyeItyOaxDnrtZGdRmafWv9LH1F+itb3PLhMZOcRsMf5u6W
	 RZ8OCr2QRI0nrrJ+xfu3ydTWkgjmXSmWb853kyCfUSXz9ypp0CXnpTojL0J0ZFeU+jfrk
	 xOyL605JxfcA9aDgwoTf9ypuWkAqFbUZGcdm4BfvR1SfCzJflwNo+4MMTKVCcvqy7EhJd
	 RpMmkTrEopyzS0sGIzN5Znt8RVOkKls2H2Qj+7fzksqWmjlm5FEQ2z5vzs8pVnc96uItG
	 QhH4wuSl77RQ+4Hif7HIo3X4uq7vPe1fyzsTxoJwHJJ5N1TffNNFGRQb2BlzuJ2/28Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o3v6M39O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnOA3PAy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6ED260A261B
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 15:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6ED260A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o3v6M39O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnOA3PAy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEc8dv3018226
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 15:12:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=; b=o3v6M39OD/9iH9+2
	Xf5NyTdT9YHibl36hcPtH/urPam+sC0PE1quCbt9Pp4H3GgErho9WPsJvgMxq0aa
	024eUwITTl3rwVE1lMWlIlLnioL8KnRrTw8wk/2V/abKk6gRmW5x30YhAimFOdwW
	utIX/RuensQntuBTKxvo/bdBOjmzsyqk9hQwT2ghAZaYMa0Qrn7pSy1IxXildl0v
	YYpfdpHOkAahAKVLJqj2/TLGOVn1RUNczRIf4tZYjX+HxRgNWKuJw+sxJMzb0QEg
	6MsP2cbHsvlFh67TU2UX1w05/HhWamLs6WHv/kQaz02CrIz7WJy5nEiGEjVIKNz0
	yZZbhg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7acafs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 15:12:32 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so216357085a.3
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 07:12:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797606752; cv=none;
        d=google.com; s=arc-20260327;
        b=YGS+ytazEomqElb/Bd2mlV3WnM+/Yt1eYl3hFCrF7k3xVltTFP1/qzbX9vW9QkSvUH
         FF/8piP+ophCVtVi3BxuwK99sZCd3X4og8UTecM9D17AyjCwrzkpyzWnQuN65uxauGyO
         al24tpuF9IrQLJW2xIUEUtfACgPlXOc9+6mKU1/FaP2bv5pN6Twg2lJA+rupOyQ5lFXH
         bgQ+TsrQdc54rCvl0W1cKwCmoj9gGMDWhoXMdx6tvc7m6IXii6ZRDuYV0AdV/u4IkcBg
         Tctg4YecsvKAX5CeauHLmXc7h1ZA7Fs/pGUKhWcS1jxAWGuC+I+GQm2/LFntpXmCw1Af
         3Qmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=;
        fh=j/lBAtCc79JQuc5f7zc2v1TOVyZkl2xZjeZXA6/86aA=;
        b=agZKs76xYcK8hd3CEVLWctVIzhlLf7Pb61FU4KjkPSlfNU4ntq9kiJ8a3XdY1lilrV
         zmfgu4aAoauORS/m1AdT+6w6GCkTB6hXsYdy/IO6B1idu6TL8o8vwyr+tXdVeZnvzxHD
         25xIsK4y28kSsX8/DDGQtR3QyN/iJXJzNc25WhIH1NloICeE3SqNEIOWxhU4y9tdmuEk
         Z+WWoZaERXgEOwy6BjIQOJbtq0ITKYfbpqaQrr6F2/uWig4+4TBVYnRCYvUwPlWSDO5i
         2fN0DASptwzRk6PhFdoxRVn8z4gWduRbuvahzHXbicP0I93zUPGAmDR9v4R6g/6qyWQB
         XopQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797606752; x=1798211552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=;
        b=FnOA3PAyM7zbDQhhPCYhs6g3okmG3HhKnbLUhFCv1qxnztGosUawG3P6ZVWtL99Wyc
         RX7KKlQWluylLJ8ybnbDVpr4OO1Omn8dm49EIjtBguE693HfNlZ6Wo+wa0z0AhffCyU5
         hTD3g9uV7+Yxc/mj1V8yvMI4hLVfsDqw1hnxAwzE7yy/yigxEun9sff+zZa2+itydTQU
         RYoFkTKJM7+Q2Gp35YxrvtWCpHieV/j+Q2UnAGX5d8OuL1GeJR3f9ZrqHh3JnOOJkj4s
         HUtMS1xYUBkJmIXiGCJhC8xxHfUwLXhp4qYeMpR8loSRqFwIDbNl6pHgPek9CYTnVgYg
         +nyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606752; x=1798211552;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=;
        b=uosNTjGUctEf+SHTLrw+SHGAH8ujhhlyse9es76iKAW2kADnLyTs2zzCDEWfIY1NwX
         1EG6hDuhqrvjlnIgpNhD1aV6+JirQzYaPp/71Ipb2fa+CJUwS2Y0D4SKMRuH0hLGSKTc
         OwlJgboEVUt36xq2GwwLjNdUVGLbDNeP2Q1s+a/t1tlSu9J4MthZhg4/0li01uQQMT3S
         pmNiVWWbrpTqTn9HmMy1lCSK/DjgRXcyVhQfCJ0KGBqqS2r+RxUdCwBp/ba190aaFBzY
         F85rKKjkKzkADr4G241UOsIFIq7P1/6JvpnBzqqUg0SY7OwN7RcYidmfVNrIVtvrDl2s
         v89w==
X-Forwarded-Encrypted: i=1; AL+hErEeR13FF2dr4KOk/Kgq1hvXLfcIwJGNa2gyANlMaU3SU6UwSYUPotDVb5SG9+0SYjtNdtrQiZdWQYUZGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtxNWp13Imz0VisHsznKZ7o0JK5/aR2A9cpqgWWl1lho4rDy4g
	zja5gEVkd0NhPsRB3JhUzovSYyqceSHV7dx0r+WYvFYS/ZfTNFDfm0T3DeX3JL/NB4NLXh60NRu
	Ze85/fCdOOuv9oAbcjpFdLlVb4cGnyiOemApdExU2yLQx7+FsHxFZefOcZ7OZ6SldQ7JOMvBK/V
	iCd0VZhsD4l23ilScfsyMN9/uRZmGJcuXNUTxBzPPy
X-Gm-Gg: AZFdTZe1g3PfZMQb5FIEn8u1Ii1jmQrb20+nMqWvuMkSO4OL5Wu2vwR0fqjfL586h4F
	72IqkSJ1v5L7batP5j4v6Qd1EfFnw8c26nQb7qUSXIjfSW4cFTPkEmsygmqrhjRVYjmXHT+j3vh
	GZLLXkvQI8P9Lrk73663GACLmg0/bqG5/Log1mK1ZAjoSdpe24XzRv3UFXzfgoilcposUnM3NVs
	esJ1agoHXPKwZ+Mj3QipNKLZczUeMrl5l26LaPwancW4BwCd2zg7YUCs7NRjlBMlWxTzwoJpx6G
	pe8p7K5G215KS7BpOD1u8OYyibPxebOYWNyGTbU=
X-Received: by 2002:a05:620a:400c:b0:94b:96d:fff2 with SMTP id af79cd13be357-94f12c9fb3amr1062544485a.74.1797606751547;
        Fri, 18 Dec 2026 07:12:31 -0800 (PST)
X-Received: by 2002:a05:620a:400c:b0:94b:96d:fff2 with SMTP id
 af79cd13be357-94f12c9fb3amr1062534385a.74.1797606750895; Fri, 18 Dec 2026
 07:12:30 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com> <20261218-10nm-phy-fixes-v1-1-d1cf48dbd918@fairphone.com>
In-Reply-To: <20261218-10nm-phy-fixes-v1-1-d1cf48dbd918@fairphone.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:12:19 +0100
X-Gm-Features: Aa3M54rUUt1_88iUaXGzmdun8aGPP2hKNbuqjMKXrGG7MoxKn5jr6sc824G5fHY
Message-ID: <CAFEp6-0C01KqZaBwF0=8Ofs02ddNyX7QgNz-Hy3+NdKigCnj=A@mail.gmail.com>
Subject: Re: [PATCH 1/8] drm/msm/dsi/phy: Hold runtime PM reference during pll_init()
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b254d60 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8
 a=xChc-hj05yBom4ZhNxUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX4ETw+HTSH+f4
 ynfF6sb90CyAqGAlbI5/kCEkMP/0cuYryN5gAcHLQNhsT2Y6smwVCLMG5WV5yk1WqqoPdT9AcY9
 nqIvzJ8hqJlM98h/cm7CCSwbblVOHHQ=
X-Proofpoint-GUID: cXND7-sTvxcHFjmoXpvBOR6tSWBrVvgx
X-Proofpoint-ORIG-GUID: cXND7-sTvxcHFjmoXpvBOR6tSWBrVvgx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX8sPEmMd4O8+f
 K25OIxMvtAeDq6a51nPOHj6B0tkuVfKitt52vUS2a2FhLzQTvZM7QAD4jk6mu40ou4gKAkqH9/F
 HmRP8O/3BO//8PfkmRo1dbdS82lG3g3qkANtYX5n1zRW9BApC9ODmMwfeokABxNOxdvOS+KySi3
 bADkr/1GoE2Q48tzOYZd6a16I7uEprqZ6U2dryguCwrcpCe4f7q4+98ncgDAb1qbjDrszlaUYLX
 Cot/xBtj+cKkDD26sZ0NWSaQHQ2RrVDY2Wt0lGvrlDE+49mQXqUqG2ipQg1RmDv9zQjpZodIial
 JMsmCE8nHCyNEde++rs3BAzzxSH6pBcdmHVzVHI2dvIsrqPzhSsQJtkyiMHSKsVvZjGYuGDuKBH
 b63eMGEtp3x6qckmA9tz7M0roqzu5xppCy0/IYjcJjtd2fm9iaTpaBnSea023/xlhBHJsiuJ9zV
 Bk/3FV5BbdDEckJ9z2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180060

On Fri, Dec 18, 2026 at 3:51=E2=80=AFPM Luca Weiss <luca.weiss@fairphone.co=
m> wrote:
>
> Commit 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
> moved the DSI PHY AHB ("iface") clock to pm_clk runtime PM and dropped
> the dsi_phy_enable_resource() / dsi_phy_disable_resource() calls around
> phy->cfg->ops.pll_init().
>
> Although the Common Clock Framework holds a runtime PM reference while
> registering the PLL clocks, ops.pll_init() implementations (such as
> dsi_pll_10nm_init()) also perform direct MMIO register accesses after
> clock registration returns, including msm_dsi_phy_pll_save_state() and
> dsi_pll_10nm_vco_recalc_rate(). Once CCF finishes registering the clocks
> and drops its runtime PM reference, those accesses run while the PHY is
> runtime-suspended with the iface clock gated and read back all zeroes.
>
> On 10nm DSI PHY (observed on Fairphone 4), dsi_10nm_pll_save_state()
> then caches zero divisors for bit_clk_div and pix_clk_div. When
> msm_dsi_phy_enable() later calls dsi_10nm_pll_restore_state(), it
> overwrites REG_DSI_10nm_PHY_CMN_CLK_CFG0 with 0x00, triggering warnings
> when clk_set_rate() walks the clock subtree:
>
>   dsi0_pll_bit_clk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set
>   WARNING: drivers/clk/clk-divider.c:146 at divider_recalc_rate+0xb8/0xd8
>   dsi0_phy_pll_out_dsiclk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not se=
t
>   WARNING: drivers/clk/clk-divider.c:146 at divider_recalc_rate+0xb8/0xd8
>
> Hold a runtime PM reference across phy->cfg->ops.pll_init() using
> pm_runtime_resume_and_get() and pm_runtime_put() so the AHB clock stays
> enabled for all register accesses during PLL initialization.
>
> Fixes: 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Debugged and commit drafted with LLM assistance.
> ---
>  drivers/gpu/drm/msm/dsi/phy/dsi_phy.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c b/drivers/gpu/drm/msm/=
dsi/phy/dsi_phy.c
> index 300b4a37e598..f46a44ea0eff 100644
> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
> @@ -808,7 +808,12 @@ static int dsi_phy_driver_probe(struct platform_devi=
ce *pdev)
>                 return ret;
>
>         if (phy->cfg->ops.pll_init) {
> +               ret =3D pm_runtime_resume_and_get(dev);
> +               if (ret)
> +                       return dev_err_probe(dev, ret, "resume failed\n")=
;
> +
>                 ret =3D phy->cfg->ops.pll_init(phy);
> +               pm_runtime_put(dev);
>                 if (ret)
>                         return dev_err_probe(dev, ret,
>                                              "PLL init failed; need separ=
ate clk driver\n");
>
> --
> 2.56.1
>
