Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606796;
	b=y1NY4s5hJ6t7HqdgyYtR4BaS4sPY4sHDe2CpUktxK6QUIzrEdH13O1GBc4a0o2FkwH8W
	 SrFFfnzsqCMAdxKv3dpy3G4d5bERVWPmNoJkR751oqGWUKt0qVhA4kHnixajI/oT4wM9R
	 JczzlKMjyxd4f+NX4T+PVaX0Y7mKNng+ZpKE8oxUzjXCmNCuFOxzSxnYYSYkkGnUsYCr6
	 GTWPsPsLKnyH/NemkpGT/UFu+YigdnCcX0oDApF9eZCnR9uMteD5NdMpidzbGHTJxQAzQ
	 gKTUQHwBg3UsBg82hY2p0kGXWVEz3qzM99Hj+O4hE0j6n9e0Pa8OEDj2+bCi89n5k3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UKa8kWxdR/pxlJFmPjd/DN5C1nDDRpR546yaTNuiFuA=;
	b=Mv8jdlR5s7YnVBarbKapPEZ4ABPOZSiwDg+ns5Nn8MCDMbqKlKymaspIJWIIRm2B9CPW
	 lx/oZBzJcP4Yaj4k6mZFKdpxKWjc15SvsFqtNg67WMjfQNQYkXZ6E5lh/kZFMLS/VlOHA
	 AoxJ/DFC6LumJPER3X7APML8s3Dmf0JFcVYYwFqP2ptV/Hk9z8OXthCob2VY7TwDWyJbN
	 10jKRX9f+nVimn7KJWARr0XTZjhBvEW/GbkLjwPS7lnm+tt05FOmGkeZ3RZ5mho2A6i0H
	 bHJqXNl+kHNk2A0vsCmcv4D3I6gXNZ0cTqZNB198KZ28Fy9NjaOlo1Gqbx1xbIC+plw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="CZjuyx/e";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDz6xgFW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E65F60A5BD3
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 15:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E65F60A5BD3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CZjuyx/e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDz6xgFW
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbvt12856389
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 15:13:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UKa8kWxdR/pxlJFmPjd/DN5C1nDDRpR546yaTNuiFuA=; b=CZjuyx/eL5tkxX/P
	TsGwg1vLweLP255IQxYtKJya6J6UNt76hyDKP8UhITRa7bhgGuvnXB64WLZkdXhi
	8C+fiHDLD7nykfPuayjdBdfFbWkFh2DqzBiyUIDIYdyssog+1PnASLv2icf7SklE
	NoajOMafag77J+wQQ6cQ570dkbB2P/dNubTpQHHUXr37PB8416oyVGhBSlPws79d
	ctfNSOJ+y03/D9xR+kGxquUZPgaFgHdUho8htH1+RfNpvpVR7AxwNmULIlmBXB7t
	53IcIIXFIBzF9R3L4gneiId201aWwhcP4xytBxsgmkloA8qIEberoGxiae3fvFI9
	suZOyQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp2595-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 15:13:13 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd835c9fc4so26179137.3
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 07:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797606793; x=1798211593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UKa8kWxdR/pxlJFmPjd/DN5C1nDDRpR546yaTNuiFuA=;
        b=FDz6xgFW/84FvA9GHdPoLzzlo1jdeKCgO4Hhax78DFXN9mmVp1rJqNmMo6E9CXVMF3
         0JtPNfGRmKs5I0tH6INjl2sWfWmNXENhyQiiL+tiW5pMvQNONI2AW3VJ6VuTk93IralU
         29tybtir90jYbZiyfAnmf7yjJ2hzFPKQcbmD2eSTM90rBHuhv0uWHKBies6WurwRB2ak
         AWohONt7jCMKaTrX6KHbJprZeO0v4W4pg+xEgbYzUW1SgWhZLkXLP41oDvNY+QBsThm5
         tWrASg3SXkEpESLKc1vM0F19lB0gOGHafGht3t47glasYbWOK8y1kuWi8rjDc/qijiCl
         koYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606793; x=1798211593;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UKa8kWxdR/pxlJFmPjd/DN5C1nDDRpR546yaTNuiFuA=;
        b=ZGlY+BdOgvXIpPMRlFEqaYx47FYy2kiYptQCN2nCVKpJU4S47+s9oh3bLsusC7uapf
         YHBnIcRm3b3wGn5Ol7HZkNwZ9U0FbbTGPxtfOaWsmGYP12gmZKD9TW4fNixqBKdzSuF5
         BeBz29jN5nawLQwbfEhlw168rbvih2UYisRbUK/5lHLH7xmGhyT/s3dnid831YwJIYI/
         Rp6gc3kZ2TglhgyQEl8+niNCLM2KSl0CRdQ+cztGLEe4OfJtMeazB8hPAPfChN37e1+8
         HlO9MN6VfZNxTJoCUSj1l8kQB+wdpiCWk7kk4uHKYU1z8SIO9niDIimUTvAystzpsMKW
         s14g==
X-Forwarded-Encrypted: i=1; AL+hErGBB85YelVtpLdEn+B7SYyvCg4KIXxVJa+KX6r7GhmgXEXjuAalMyWERqnVSgetm3Tq6g7kvP2tjUN0Ig==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFAUa1L6caYI121uZ6hOBF7XjQ5i4MzloMnWsMPjfJmqjGFT4q
	V7K3CRVIDWHsgQbnaGmuuwcFgjfWMKmj+l0HjwlQA3wrnQw6ccg2uyM3Z2ejWs5JEAuWNFBHAHc
	cgdbuoeYHv7UI12d6uuQwalJDlLTbFbJhsnYWALXBSPvxph+OlDHuHQDk6t5oGLBtTw==
X-Gm-Gg: AZFdTZfXzbaFbEEBUUKPF6AdWtiBYqn/wG2P9kp5zIfsSc4NbU8YUxyqVqvFZEzX8jm
	G/NGHxEKRl5plr8+Ctwj4yoHlYzVB3Gr4iqZwsBMQBmMG6Lct16FutkoZV9/BLy4tbbSZddvdTT
	DlkjDtTApuS2Zs0Nb7uW5CTEWJ4/Xd7hASlKbvBqQ3AXlm6POax4ZkHP/DxxGmNofWGD0Gagfqv
	DglQeJZKmOExBPMr1m/PgnwvStXxuEPvtjdWmrcDJMm93ba9cgmeZhV+g8q7swn1Ks8gPikw9NK
	YmLybiT9IdVrQRVeJX6lZjg6DOiyb2QjlqZiWgyE2TJU1LiURaJhlLBro4jEiHspEAZg8aWik3U
	PNC9K84NY6ylq7Rv5gIFDaWDVPh3BU+AwvUuJlHwWo75+zFA+4yEx3XxxzmA02nGTgW/vIS1vw2
	Tg0fweoA==
X-Received: by 2002:a05:6122:e26a:b0:5f1:d06a:aa8f with SMTP id 71dfb90a1353d-5f1d06aac2dmr625396e0c.5.1797606792424;
        Fri, 18 Dec 2026 07:13:12 -0800 (PST)
X-Received: by 2002:a05:6122:e26a:b0:5f1:d06a:aa8f with SMTP id 71dfb90a1353d-5f1d06aac2dmr625351e0c.5.1797606791960;
        Fri, 18 Dec 2026 07:13:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm268722466b.67.2026.12.18.07.13.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:13:11 -0800 (PST)
Message-ID: <7393f54f-2250-4a0c-b614-39e2b7b09e7a@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:13:08 +0100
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
Subject: Re: [PATCH 1/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add SPMI ADC
 channels and thermal nodes
To: Stanislav Zaikin <zstaseg@gmail.com>, devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, phone-devel@vger.kernel.org
References: <20261214172723.674944-1-zstaseg@gmail.com>
 <20261214172723.674944-2-zstaseg@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214172723.674944-2-zstaseg@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ylRMh4CfCOpSI-wdivBGcY7vXJkC6rmh
X-Proofpoint-ORIG-GUID: ylRMh4CfCOpSI-wdivBGcY7vXJkC6rmh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX63sxenHvBQP7
 ILUt9bzL6zoGfH2Ok2ro+zzE/5l5e4Pbk3hNILq2CZlWB/7vb24K1sXRwVYWpCnoRpBSL4nRYXQ
 zPQ4ui469TZKtl1tgIliFf/rXzCyfeDwDPGFyrU4BXG6rHf04GmNpr9W0Gp7Ds0VPK+HzC+rAJW
 SveLZMezslDE+LIibmlx+jXtpo9Ae0oIbvAW/1Mz5+TlCNJWX5dJap2r9R7nsXWhBffi6Sbay2L
 MMeVt3hUv3RRL64cki110jmR9zxuGxRdbY9bAi5af03xsfeosPTIbarnXSgIo4sZ41ujqbkW2wX
 jhkQiDn5KWARmJPjjNqj9IkPpS99PowDpsKEHPyfEDUBCP/qHgBoxB7kktcmASKRZuTr9e7JncU
 olCt8uXS0TyO5t62v5CJOZmG15BEMfyoRkDh65ZkbZZt6g/IhCWGt9bccFdBVRLH8UXR2pChgNp
 j4eq4ANQDf2cWVeOoXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX0ufY2CwO2OD3
 Qm1j4fT5B+odhMlrjHaGZmeWpR2F4ySNzGE4kF4/OTs5aR8E/yXWjMn4I+PHRodwA5UVoYqyvir
 iPNjH+5x86U2ki+0OHjCplIx6zdMRH4=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b254d89 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=m3LG-hoi448eENs3Gz0A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180060

On 12/14/26 6:27 PM, Stanislav Zaikin wrote:
> Add the SPMI ADC channels for the PMK8350 and PM7325 PMICs and
> describe the corresponding thermal nodes.
> 
> Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
> ---
>  .../boot/dts/qcom/sm7325-xiaomi-taoyao.dts    | 213 ++++++++++++++++++
>  1 file changed, 213 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
> index 2d19101f3a51..b47d3cfcb0f1 100644
> --- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
> @@ -218,6 +218,106 @@ rmtfs_mem: rmtfs@e7d00000 {
>  		};
>  	};
>  
> +	thermal-zones {
> +		cam-flash-thermal {
> +			polling-delay-passive = <0>;

This is the default value, skip = <0>

Konrad
