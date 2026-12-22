Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950745;
	b=PJ06rxHubf8qfnnXkerfyRvyCAVT8Zx5XnpqAtFdHW96XHwc9pMTyuijtgpaXLl9G26H
	 Te46QMbQizxUyx5ce7QStOoQ398jlYq6Sfna65fmF8+OJlQHN2bsx/RM8Rx8Efj1nQmrP
	 DHQcAOQJzhboQqD6IihaNO5yccAycyK0hi5NP3grgLyhNBlN5hZn0cPFx0P/LX7ZFArhY
	 FEGpsuliizwLwyiX+1HAngXtXjRmIeFGAJBp92ibGxVMLw09Bf9Vn3sVp/zeTvS6WlzRC
	 cZHG3oBi3dHvdbO7NqKvH9vyf7KAw2qdgnGOSdNrKIVmFBQ6igH5uVuHEbGMFiSrGYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
	b=qlMiJ/1zzRisNXd6pGmu8Grb/VOl4yOEtSjp7oRkN+elNhwXHIzmKKIgF13y4O4a46o8
	 PPgUTQ0R4LdD+wY/qD69lCbf+/6VXC6fq4SGgNlR/YZAw8tGTOR8fcRYYFHqXynRpmOEN
	 uOwNlhSQCacQdFct/s2FBMzS1xyvbpX5cPCQdwPigiOwwZqa2uA/emQdatbL3qjdWqnHn
	 /nLhDul6Kp17VWOOS7Qvs1vV0wQebL/QH44mUjOU45zi6+zbag1kJFrEr4UO2gngN0DiR
	 gTrLs1muSyAuXJyekWb2zYM9biOL8qiTf8WG3Yz8kHTA4LafcLNLoJwg/9WTElJT2FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSKajSAk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fvr3cTmG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5511A606A337
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5511A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSKajSAk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fvr3cTmG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELTFA3955933
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LtZvMTaAH1w1Yzr94NiTasUX
	AxOp49LWoH0evL8B3fs=; b=dSKajSAkE1yV3ZncSKDw4OSABYyFLQmmoBAitG1v
	yXd2yTMhOD0TepKeDCRZQXSyF/Zw1UVmWJA+5wdU1SOBpgRWT+Eg9dGANm6qXBah
	hFa9nwdSxhTBiorBLLlXtNbq2a/5d+XECeoSaEYELyzpDRYZkz5RQpQnpWuP7S/1
	atcVZg104bOPVceGytga4zQkihyv304n5LqGSWCsT9ZBP6Vr9ZnLaRrtq7BBAvoq
	ufsT8gACd20dcq03j+ekQ1S5EwC5/gnC4Nkw+CzSLfQJgFeH8m+Hg84hW9AwzLvr
	5CBwFd6cCdUM8WrkgiZVsvVZAeb8Jd8+u/rlwAXTthc4Gw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbugb5h2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:45:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953c4593936so159169885a.0
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797950744; x=1798555544; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
        b=Fvr3cTmG+M+p6eJgSht+YiSbJgldarir01dPQttWHB7eRrckTSKUa1zeYLVpHewu0M
         1X4pm5byXnrdvMMkZ89gIU1g7e7z5d6yh7qAEM7LmvbCLmw2wLw66OX8fqUYMUVs38Ry
         kvMH8Qi76YMDqVnYTjhNyBKGKjq9rVW4ALku3UK2fe7as2BhnNVDVymR0p30XROZ4Osu
         Zzx65KHofbVQs3o5sD9Zhnt/lsh/73NRqnB9vyS726d0KI7EMtmDzPWGBQVdS0CaH+SG
         73SO4AcP1jmW0tqy+9RT0VzCRCvecd50GUrgIRa0vk9QCE8PeeskSrJVdfYo1C+B1+Fm
         ua5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950744; x=1798555544;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
        b=i+oRbBCiiH9ATfYN1OPxSqx6RICifrjnpaMzJRLKLvoTKFWoi6mGC3JbsuhvDOy3zt
         Fe77kNy4ruorRXHG9yhjI3ZA/V7BuwdhOzhAOpI3Uh5yRUd8LwkGmh30R+5zMK5RgLbI
         Znvt8virFd/0+7BJsVt2mpJH6iUDD2Ko7khxjwCnnLoW8E0+3xUoLuaP/j7g5e7NlKca
         aC9KiPvC4e3bzz0QVWb4jqwz2IHftjdt6BsQD9jXgjpw1Zmtf3ScGQ+rKNyXBM9KpyED
         37/U0/kgw6ZoTh4eLCP+YOuHKoBufXV69RRnZHQwFY//Otcx5NsEINz9yEaCdmUbHclA
         S4PQ==
X-Forwarded-Encrypted: i=1; AL+hErH70N8LlppFR/1HdQbxF/W57q/b1dKWQp3OpjjeNWwIJJPeMIlwVjMX0Zcz5Me1Av5Jmj3qLpGMUudfGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkSBqVSvGxMYReyslSgVXGeYho7iPFK9SCkW469TBCbJD/JI6B
	Z+H4WhV4ss6dOEkwpMdGDt2kDz+1Er/NQCVabs56HjDlZswwQipEbkzPWqTWTbXVtJWWg4Xq3mp
	Q/cZ6z0M/ekvadfXiK5zd8SuCN3Xa/f5PA2fpRHqQY0cT3zpGUG0YCGPygwICjOAHpw==
X-Gm-Gg: AZFdTZc5SHknbgYS0ByEVo2vIUsWXUFEZmBCzMwQ85QF5D80bGi1zfvuhOjUclX2sWq
	3Mz/fgSFkyGKF/NqRnuzUkHeAbCRbqQQOTRzsCe07BiuQPmbBbFbVfQQfJv0j5P5WVIMSngWluj
	PIOygAKRwwkYW5RkWDYNaznGWSQayHMw49SeP1UzE3SvZ2WglNmp9+iwdwcvIfUuca7KWGtAecP
	8XZ08lWvJMtFAbCP6m2ZP+D794J7dn37ZsbN2mgVeQm8a6OslZ8zFPWdiTPcS69ECXM5VLFjLA1
	7OEGbpkET8pypP4KytdiSQ+iOxERzOlQxUYT/5ccNyC5lCPorhQT/vbE/xGg+9FhmbXuIj26QNy
	wGgqt67P0A6EK5bK57Q8UrJhyKi5qs9NT1S48nrD1XCBNlKQ4cID3jQLKRIXY6UpNE/LbheT3DY
	ZBhsq3B96fdb2OQaIPs9UrAb1WieO6FJHSBzL3eapn7O/IxTjneaGGTjzOfw+VHuEzPYEtE00/
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id af79cd13be357-9562b268fcemr424298885a.14.1797950743492;
        Tue, 22 Dec 2026 06:45:43 -0800 (PST)
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id af79cd13be357-9562b268fcemr424291185a.14.1797950742986;
        Tue, 22 Dec 2026 06:45:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a5b6sm2105501e87.73.2026.12.22.06.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:45:41 -0800 (PST)
Date: Tue, 22 Dec 2026 16:45:39 +0200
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
Subject: Re: [PATCH v2 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
Message-ID: <jv5lreg3r2t33uw35aneojnid6vuh4hmtwz7hp6ekpyqfm6td4@jvz7oc76zdp2>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
X-Proofpoint-GUID: SZq3M8Vupb0ES5FZCYFVYgvwWOwJVYfD
X-Proofpoint-ORIG-GUID: SZq3M8Vupb0ES5FZCYFVYgvwWOwJVYfD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfXzyAh20MyBbD3
 RVpntATeEw4ea2/jvmtU2fLlHH9T2hlooLk6xS3FG5p6C93KeSZ2B/IG5Pd+fMQvY0/oAxlK904
 lWHU8ViXPWsWl5rDI7nN1siswIdFXBA=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a8d18 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=V7AilBcXzoWRsOkWEVQA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfXy67YXskx+2sj
 TmsYs1QD7ttV5Dcyb7ZGm5dpVRyRZMIGiyYMJ1DU2aVfs+EPyxwJo0I3qo7BUvCEI8cnollT+pr
 K8+fDbslgqZSXkmBdnGyW6+RyWq7CYtCgOrbD4pC6USUQEm4taLKaRGxr/YB2KecCR+OLgt/Afo
 TJ4/FpgeAbqRO3TN3Zo3Bsaqyawr+TFJIc+shxJ34wXvygpe4wz0f5N5JcQmZPqFxIN+nuA87+3
 BzMk+nrZgCsRU+cRMOYapOxQB2QofouBb9ylxuR/atHieZdjSXy/sRRHGbcdKblwTHsLk7UvtyN
 hhn/W03BKryabuAAj6YE2X69h0lDaB+zsPhUbf0RXntHJZOzixF9vj0cLkjDvVSegcvJgVOXyqh
 neGGZbH3wq32RelSw3qybCHIkyyoUualMvbC4QslCNxkIvJZ37df5NKAqWl/QPHYFGT+X2yXGDc
 dUc1clC3KQft7dn49kw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220042

On Tue, Dec 22, 2026 at 03:32:17PM +0100, Luca Weiss wrote:
> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
> function 2).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
