Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994507;
	b=bX64M8RZX57euZ39u+7e4ori6sBkDrQaus/oKCCOTjnIkJZvMkI2os/RQBOqLb92X7CB
	 8fVFzqs5QOeK+C0iIts8PNaPPwgXWxtGrHU35cysmWl9hvQjAgz1MmZ1JV1CWhlBHf5gP
	 gQwnLuuVsqwSByECfA0VLag0k1C40yF3HWeFLl4eD1OV3RpNEhjWLZsKNFya7YLv5wEJo
	 /tLWqxalO75eq6L6LlNTZtnFjQuQQPijQBg+vouuUsHqzu/R+n/jLDQCIXOIi84n9yO7v
	 5sYhGdjD0SEycxV5STT6jNAmku5x9xtLhCFqGdZ0RM0sRJ2pUx9UuKAk14TD5PRlilQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OZaaOZ4vnPYDQPZuNHNjzTouyHV6Q2kA51pgluPWaa0=;
	b=fzpSeW496i0nt7iINO+nQdi8/VRfdF/ru6XCKCKOete0mHUPBnols2aPYLY0xHxsQQr3
	 6GsoNpg6M2Q3wcpA8wzPQiuUOC7YpDcFk/1CwPLhidjD+dGdQI+Y3UVhqE8mK15awxmY/
	 1k+qPTjd9YFUW/RJdUQQq5dvsh89mWWvHl7oZMCHrCTaLQ18qvWZenVaMVKTynkMzBtb1
	 xdZJxykWFFSHtlH/Lx4jJt1a/TTHrITPeAof4tEhiYYqRSXqOtNB8ybFzFcl7NiGHOCxD
	 t0Voq/WdZc4b2Z3isUWVwhX2l3MHlcZ794nVMZP8svt0YX3sLQqtLYGRV7hjypsCPVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pmC2OBMK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iMZTg/kR";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CF7606A325
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1CF7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pmC2OBMK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iMZTg/kR
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRVS3882603
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:08:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OZaaOZ4vnPYDQPZuNHNjzTou
	yHV6Q2kA51pgluPWaa0=; b=pmC2OBMKQu8vFUXuKQn6FI4cTqKteYNYM1ZZuAqO
	gx+MVgYjavq0pQm7+aMc24xYIDxfx7eAnuby5H+WQVsS+K7NgS64f4SyyJNpNK6t
	gYznKTyl82XCfz5P+jhgiSzU0GG2bZSbuvA/FRo2jnwrtv1s2tCH9uAX3bQpyOOJ
	CS3uYFS2/Tk+Bb19Gv2mXbaB9QXI1eZ4AxK35vhLmBPeg8qFxppYIt/8y1itrAu6
	kImB8w+sZahxdZM5fwu4Ulo6wk+WcHfK6omq31lepbdANtA38Ubth2O+2MEUmjFG
	f6wzD9gUtahO2qiCzjcfoGzn+7QhJq6j3Q5xRDfERketaw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1db7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:08:26 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7b206156cc6so777701137.1
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 05:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994505; x=1797599305; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OZaaOZ4vnPYDQPZuNHNjzTouyHV6Q2kA51pgluPWaa0=;
        b=iMZTg/kRr1bk9OaS8qpEoQ7zdawlal6S0NfKF1OaFLtOk3xSt2SBcZf/8W9CqvXIJD
         oIvax0ts/RPaqG/XzogxCJGv0ESRHvWt3bc/SZam53YoYkLPO3T9bM8yXpI9nTxYlo07
         R3rX2D9Dhf3jHPld+GaUHp44OnUeZnmrWW+VHdwxgkoF48bAJRcHYPFfw69E08W9q83F
         wJtzMq0MFsSTjKaqC2mQ2DZD5tvWef65+KP47DODpi5/L6dmsOvR/untfr2QJIke0pff
         m7gXyOOPQXrcnahIzeyzQNpKteBh2cJlTzWA0MIXUoNZ+7LN5l5FzoVTcV5Db/srWLpE
         335Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994505; x=1797599305;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZaaOZ4vnPYDQPZuNHNjzTouyHV6Q2kA51pgluPWaa0=;
        b=YAlGFCXm3S8soi+GxBKOefo/ODE20kDJ4FkZ8hcFEWllqbzJDSmYDnod0l4ODUtrwb
         /0mx+2Zfse6LoZGg4SPZpcjj7T5V55CmYeqD46d1Z9YTBEj0azb/oTin20v01SLA2k99
         B+Dpaf/SyOCksfMfdzHl0qy8st95H1EtAVn1gDRwtFBwUVzu1ks1amCQqowpi1dEAQi1
         IAqztgF01osTY910xU1TYseZwEnDxwxxajU5Nnrg8slZ2DCcxxjy7D7dmjZB17ODLK2z
         cpy9jCB+SQFAU5Ye80nbp6C3M0XCgRF6aujUkB5GqxO80Da6RFRbenaHnCSMm9gM3sDM
         Gbew==
X-Forwarded-Encrypted: i=1; AL+hErGCIsx8+dvoFsdZ4D/0g8hZVLTyWY3wHcJgSHB/y3j6G+oSHo3eZhiOkz/j/kV0nvasMEDmAsYEdkF1oQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHS7yFEBiJWOovk3kE8+3CQ0hu2dB4/N0k4K+b8MVKWsnJAtFgq
	BPT1KpxBeQs7tdAiG1DTAHKpMZ1n0gZKyrd0CM2EJVLfxoRxktAFEEikkI6Q35X44T7lQRMFBuf
	fWhRXRdf7uj3T0S+lBQIhynNhX5n+PI9rgYITQ+kzZMNVK8jq6E+iDLeOKA3EYebm4g==
X-Gm-Gg: AZFdTZd7wus5PgYOAquXLSMmF1rmUdcIM9biaj5eIPC+v5WwOyB29OtgChDM//Ca8xs
	vYYXjAgnykeB1Tw1SuO7bwhW45Cf9cDieUowXe4dW1R8UaxJGKGIUOMmC152GSpNywHnNUKNquM
	9KW3hJhnIO3J4epTwfRsov/tBcid77jTLzUUn0edT6pQKf565vsn4/bnC3XNwgUiNj4AZqU1g6A
	tsv2mzalwypFN/1tgO75YbcRbG1zb5pzevLsV4FGdK92Ys8WWYcXuylUu0D2eK7eTQ2tf68M4OD
	OpomBjSGhntt2kp8f5nucV3n4pga/rDPLZTfK8HHEAyE3dic4z/d4Fl0IuJdQ6mzKqsyZir57uw
	cQOEj6Obub4ScZNhYJe62zhOWxRnDCqBxAmFqTnNehGnsu9BkUZ2RNFNwIy5vnWkos99qYY1MpQ
	==
X-Received: by 2002:a05:6102:1628:b0:7db:177e:825f with SMTP id ada2fe7eead31-7db72d91e3amr1973608137.3.1796994504887;
        Fri, 11 Dec 2026 05:08:24 -0800 (PST)
X-Received: by 2002:a05:6102:1628:b0:7db:177e:825f with SMTP id ada2fe7eead31-7db72d91e3amr1973578137.3.1796994504259;
        Fri, 11 Dec 2026 05:08:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm4853629f8f.8.2026.12.11.05.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:08:23 -0800 (PST)
Date: Fri, 11 Dec 2026 15:08:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845: DP output must have
 sound-dai-cells property
Message-ID: <ssetah476mj6vjm53odp7foduawtjb5jf427lxkwmd5j2cabkj@smj3s5kgdl7y>
References: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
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
In-Reply-To: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
X-Proofpoint-GUID: qrBl0IyZsYBsWSQAiuk3YrfDsvoLj-0l
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bf5ca cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mEtLixGp2UKio7_-EUUA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX5UgSAYWU/ICN
 j8pQUYN8MMTR01Am54MHafd3zTqgeZIT7qyc8h6AKh39SDHdsK1aI5GOIO30+eIkliWCRzF8S+B
 frENXgEZ20mFaI3ikaArhzZ0LvtlMiZv/SjwSkGAQgfQHUbNVTQUwLCKYnW84R4SIxUUOBhtyVt
 whPI2e46z+1sYehjuBcj76p+coSzXiZftDBt+hhmgVhd6DtIetxeOJA/+9Ay1PmZ2g2A894RObN
 XumxNDAwUti1CTIxDueeBaIwtn3YoLWjw9t8xiKj2UKne7NU6OPtI1SZzc591Nhn4XBgjdDStFP
 zrj/KVxxDqHWR10I6Yea49MYqg4YO1wYwjneOYZjE35nraPFt9Lf+Zm1EBmsiWyxhzfDGOWnboJ
 hTtnCgzz5aOFAMPn3i5wkOI+VbUlQYezZuJ6BK5orn34cgmU1drso8IsklOrtiUP7u8yOmn+/E4
 8RLUS/Y8dGjgliCv7EQ==
X-Proofpoint-ORIG-GUID: qrBl0IyZsYBsWSQAiuk3YrfDsvoLj-0l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX1R/e5TqAqCS4
 BHoAgbafDLnoOBu2/S2fj7OaHTz2LpHtNY6iaxO0OAtaI81XwIUGQ/nw07IV+D39qJglFwtJRhI
 vw3FliZFinXJPGT3EH1r1TgBRjSbiH0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1011 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110052

On 26-12-09 22:40:53, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> As documentation says, every DP output (excluding eDP) has audio output,
> thus must have #sound-dai-cells property
> 
> Cc: stable@vger.kernel.org
> Fixes: eaac4e55a6f4 ("arm64: dts: qcom: sdm845: add displayport node")
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
