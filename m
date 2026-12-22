Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797972369;
	b=0rClj3IBi/+V7LDcHe+Cv3JBJ5jpBl41geOq3cKCuvEN9lBuRrK1VW7exoVLrELT65fR
	 aasEAbShfvgslIRgR/q5U+WJ2ZAmwtrVt09OxtvJ7SeJjv72R2cHCJ8p+bBid97lVU7DO
	 mMqbktCNUxG9oGM25B7hLNU7PYdMwhwqoHNMAV5Yf69BIAuDhBF1qKGAeFO3vkOr86inw
	 QvIn8vwMZkVZu+bPN+AMt9XqF6JJWFVSRhybk13kh208UmO2mzHW4oQY1498G0kUKDgtA
	 D4uz1xO84GYwOH+n9ZMIjasbSUtbyvEd3LEhmnmDZgvLP41x4uS/aNqzQ6E7NJiD+7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
	b=yvFnkMFVrIUr4cK6T+Sx7Z+ah6gZzJ7Yn6MJi4JiimjVzRgp1ALH5utEAIJh3Ta+ro0S
	 3p9r4Om4UU8wbjiqD/x2p+35liLLAg/x77VD3PLgmixNGUcJKNz8JMSZ2grmh/QKIzmm+
	 tN7yUnAFmvBtZ5nu2g6ajXmKU5L5mgdo4JkBWqOtBrHyyr3vLJu9HkpWoz4G1zQZN69nr
	 Oo2YawLhjmq2Gc0j3s2NUFfgK8p8quHlD7hXjuYFFvbzXXQvTm2TjSOuYlNvYawR/t1+S
	 6pQiZ/WQUZxwGg97eFu2RyI1yvJHo6t6m8dWS5e9Y6DK7iIptM3XpZ6FxLXQTpu/jBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RDwfF6cw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWa40Bpa;
	arc=fail smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DF4606A680
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 20:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DF4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RDwfF6cw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWa40Bpa
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZosj1548831
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 20:46:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=; b=RDwfF6cwllEHPv88
	I9GyvRZRN2Bf8UZBqibO4E0uZuPaLpHWpKrvYSGX9Y+XtWWfgttB3/EGTID0iQiC
	DDiweMiapv63RhuccJhbUSTAjapxyKTM/KO/os4ZyJpm8CyJPleYBDmbTQrJc+HH
	ndoKSDk/tjt4cvjy1KikCmo55PYgbdPXtr6DSOk+0hNGyNSKDMV0mZzWCs/knuir
	JkuxEtD2dE3azJs1RQXrYaoNPOGRyd/7aZPBoFnQ7IE82VXqsKkRvvRNSV4b9kun
	gU3l/0ZvLAgeJcMvNQFTXpc7uW8QpP92VnM+cFE9f1tmuZ94+VpOzAUEeerR5RMn
	e3pC6w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0dsyye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 20:46:08 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9538d0fc59aso244610985a.1
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 12:46:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797972367; cv=none;
        d=google.com; s=arc-20260327;
        b=JZGLdYCRpQoIlXkZTzRzBbno/OkRoAh4XFgw22n4M61zVlprR8KM3c4Z4BsiK4u7ls
         u6pVJQJ/0qO76bzNUBE3DvzPOMTPCsgaZXTS32K6sW4ucvDUjrRVo5eG6kRtb/YCR6rm
         SCxJqqif604M/A+NsijLzBPb2mVNrCLku17RxDhRtm9Jlj8gxG/hjT3gZufeo8fpi4IK
         29m/0SgEvp92iE7/VgS/mPMj6zWMCTAIeQ8RqYlnb5xEGHbDFAaLaedADCWIIQtnODy6
         0yRx0JZf0u+lBzMQfUrOrOTLTPVb4SRjWPhME04D6QgWcu+20ZYxpnkWZvZkrVJ+a8KB
         i5dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        fh=jqHk8oMEiREMcwZI+Ye6ggoAD3KOTeUI5MVp5/kYECI=;
        b=GWtaC2O29CNd6V0kdEpwIvglXzvYNOlXC1avCo70j+H3PQa1PxGIiKwKuLqntYmtWo
         0H927L+BKvpEG5C8JyBLiFnWOAnnm3Tg0O5QjnRr6tGRCeEMtY2wDFe282N6DKGBjCxm
         oFpCtlSGB15Okl92EmDOYJXl1PeAK76lrUgAN8TPGlMzKUlz7Zu2diM/OOR+EqITfNNG
         VAo+/bJQoO/R/QfBA7xfaBQvrLPmCXjzpQUar+U+WKvJH8QOkIUqs53jEFaA45IHfEAj
         4Gx9JtNFWwA02qR1RU9Fw116b1ogZXE77HL3PEjUhUrJwMmYPXh40jd9XXxNLJpkWxw7
         EzNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797972367; x=1798577167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        b=hWa40BpavTg69rtkfW1Z2VH0lTQj8PhQuQQw0jY34t/Ugm/fRp5nlEFfOjgwa4N3nF
         VTdBDJBWRjMDXLoEuE6T99PIwDa/OLqR/LD02ftB0nWm0atoPKsZ2Z2MiZXkEmVUInIp
         fxTccNdqNCgj/Ww6G4Z3h+LWJGADy054/lJNyiZ+9nbfA/QOdACCicJCIpXjfSB0SegC
         hH1DPfuaxZzVdYuJm1N/PpXQIy61UA3XQY13gSh8KlpsPEN7jXmLVcXB9Vtlpkw+VwW7
         l94JfubWdfHJbL7Y2fY0pH2GJYichlBR5iXpxCw5E/pB38B1oACej8W8qnjeS/ZkMt9o
         K7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972367; x=1798577167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        b=EXam7hP6fqMkKw7jVfT8Hyr/qOOqNnndmddfcK09u+Gd0vyrW1mT18ZcEeNxR2KtUM
         CvoUDqMn8YB8QB9r0prU7o/XDwLvm9umlapG+Q0yUcMDbonT0l27BhhuDtXOQH1s2tNt
         xPB8NYU2A5e1Mg0eZzAChYP+tIXmPfuSoWaVOZuzrVLgYgAREq1ABHUWOceaDjJIqhwi
         HD/XYcHxxumoB31aLQgxV2bOJ92wyXrHk3xEnELO21AUbT/GKECFSeOPtZ8RymEpCjJ3
         l9bav66zXPpGHkD6S+slkbBepYHkSNj7hy06vtXmYn+djzrkLTaPWY90UWUlat8qkbBb
         lgGQ==
X-Forwarded-Encrypted: i=1; AL+hErEbVBfEgRAbKXCxaq1hjNcrI0E/99Ce1bSSKyIl5fABDNl4Lad8XFIc25hsUOycSLGsipRkMHBabC6dFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0ZPO86rwPnWhChhRo4xNMvZT1ERFmdg9dvKw0l69OqVKUZUye
	xg0rqIiObjV0LKnsr4VG41FDm+vBx1MqFeVRjm4hqtWXdoZEaSPfgP0GJZ5EVCjmhMyoZxPYrBo
	gpUpVnbP1a8qtqWC+477hZsD2uCMvBITQfulbF4QZNFkOA9oiPk2GCSYK1omsxpv6l5I0Tc9r0L
	xeqoLUG0d7sqWlLRvd8wWRXJODuaxMmDC3xiTPTOIs
X-Gm-Gg: AZFdTZd0NMI0MsX/Qx2P1toRaQjLLMXaZArH65Bn7yQ86TDNKw7Kzbfr6MoLiOgkkVq
	Ri0EPqh2WCRqg79G6FR0icWEE03WLt3e6/A5IMSWr2BO9FEdy35SRiNrxHHIjaGaWXdt4haJe4X
	f5B8zw33iruXsZZsIxcbjrENiiViiESsi0Ssd+z7NAMMM7y3j2RGNuQeo+cp/7ZRb0vGCkr5096
	l1kTnMAmjJqSAgowWJ9WosKHkbV5ggJVt/10TG7yaF/mJdoIswKQQSdg5kjwrDQgE1coh5Ko1vk
	ymSjtnAcVXEgKAcx2Q1GOa6X4/pRlRzViGR1QTc=
X-Received: by 2002:a05:620a:4405:b0:953:2649:e48f with SMTP id af79cd13be357-9562b83dcaemr617202185a.38.1797972367358;
        Tue, 22 Dec 2026 12:46:07 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:953:2649:e48f with SMTP id
 af79cd13be357-9562b83dcaemr617195285a.38.1797972366805; Tue, 22 Dec 2026
 12:46:06 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
 <179795397462.221401.4069527757164235286.b4-reply@b4> <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
In-Reply-To: <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 21:45:55 +0100
X-Gm-Features: Aa3M54ocHuAmFrWThBkc875eA1MVjbChwRfYTM1yRw28C4R2gQTo01pvSJ7IcIg
Message-ID: <CAFEp6-2-jMaT1JXCWXva5Sv_rtu-FSMAR3r37FPGEvnuH-qH_w@mail.gmail.com>
Subject: Re: [PATCH 1/9] dt-bindings: i2c: qcom-cci: Document opp table properties
To: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, "Bryan O'Donoghue" <bod@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Of8E4eUj8CrY1Ip7vZ0dglCr9ykJTDh7
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2ae190 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=OuZLqq7tAAAA:8 a=ukP0vH8hnOSFVnnFPhwA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: Of8E4eUj8CrY1Ip7vZ0dglCr9ykJTDh7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NiBTYWx0ZWRfX2L1dyATFRP3u
 NXszcMNs3IxmSmSeJLiUjDZ82gQNwFgVdGTcYlLtoF1JNJMXbPLXYgC3bAIoeuA3JJd6ZIu4fnu
 RugtCf2F1lrfuYlZqy+9q4xHL/6fQ/I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NiBTYWx0ZWRfX7GEUVnU2C/7O
 T5e074CceyrpYglPr4kFiduRadAYijWaIv14WcKmNph0TJdRJZszUAcGoyh8FsZZH4PKFm64ItP
 WW/M7b4p5qZoZ2NeeHJxo+4n+pLq4NrnEMeIo10B8mCk+Jejo8Pol7rSU8yZHENJxBSG/c6w1FH
 lPKtS4Db4lIn2812bnNlgQEjfRY+1rP4JFq8a1EZEt0hEeAwExCiIJFvIVWzcMVJROSxwOS27wB
 aUuPeBjVbRlkHVp6W7+hBkYKBnlKFqWVnWCdUakCBAYyb9uq59BnngziqjAkW17srqd6HdmvuDT
 nqhpwL0xJFuh85NjCxj9Psi21mgdOGbcFWNgHO0vWFnHVL153L05XxcvXa/CROX0FNIXog266cH
 h0q4BfSCQsISsCikdT9UBf8s7b9HYKZkqeJWGR2UapayRF9hYsTcRUMhP9q8YY+xwdnwg6+JAv4
 o+tslVjZ+pAd4XZK3nw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220066

On Tue, Dec 22, 2026 at 5:47=E2=80=AFPM Muzaffer Kadir
<muzafferkadir@mainlining.org> wrote:
>
> Hi Krzysztof,
>
> Thanks for review.
>
> On Tue, 22 Dec 2026 16:39:34 +0100, Krzysztof Kozlowski wrote:
> > On 2026-12-22 11:16 +0300, Muzaffer Kadir wrote:
> >> CCI support for opp tables were added in this commit:
> >> commit fa1eb3af12fa ("i2c: qcom-cci: Enforce the required CCI clock ra=
te")
> >>
> >
> > Hm, so how was it even tested if DTS could not have any opp-table
> > reference?
>
> I can't speak for that commit. I tested it here with the OPP table
> from patch 8, on GM 5 Plus (shamrock).

To provide some background, although this was not the primary
objective, the mentioned patch does indeed introduce support for
DTS-defined OPP tables, as it relies on the dev_pm_opp_set_rate()
wrapper to set the clock rate, making it DTS OPP-table ready. However,
dev_pm_opp_set_rate() also sets the clock rate when no OPP table is
defined in the DTS. In that case, the available OPP rates are
determined directly by the clock's capabilities. This is the
configuration against which the patch has been tested so far. No
DTS-defined OPP table has yet been used for this purpose.

So it's important to double-check that the CCI bus frequencies and
voltages are correctly correlated/applied (e.g. by inspecting debugfs)
in regards to the DTS-defined OPP table.

Regards,
Loic

>
> >
> >> But wasn't documented.
> >
> > It is one sentence.
> >
> >> Document it so we can use operating-points
> >> on cci.
> >
> > Explain why do we want it briefly. We do not accept new bindings just
> > because someone sneaked in via driver subsystem without review.
>
> CCI needs 19.2 MHz or 37.5 MHz depending on the I2C bus speed, and
> each rate needs its own VDDCX level. The OPP table describes which
> level goes with which rate, so the driver can request it.
>
> I will improve the commit messages in v2.
>
> Best Regards,
> Muzaffer Kadir
>
