Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033818;
	b=SfxcLiX//vPEX9HHmcO4rdxp5TO43p5QovP7otQSFCVCQP0OncGmGcyIwYHD9pc1bXiL
	 A7+8cLjMbrU/tT9/ywZS6KKgqDDmHxXjrtXYcDfAlQWreu/xH12nS82aUsgrUUZceSS0w
	 p+CJ0xGRfddyzzbLhGGAQzSaoGuUGM2DortZGXQZDmJM52ULSxK9RL9U2o/5oWzTE1Y2f
	 /e+xrt9T50zbG5hVmLUEDOdiPZHx/04muF3gIt0px4/UIlrupkXGREFYuUtikApPfXHwb
	 8iZy2XDYNju8C2qpCkZwy8At11TBXNoBRabOON1TL57xwzAFcsHqykZ0gMNphve3Eow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
	b=4+qYMxJEJGIWP2awAuA4jqDsqGX+IEGzfEpntH5XaAHb3tKeTHA0Kus4wvsCNK9XbkdJ
	 td2get4rswzSbH5oT58QcKbq0OC4yOXXjx6Ysg4FQPM/hmZx20I604nHI8xsNgkb2KtYD
	 bQyJgAcGGJYrP/0BVB2P6WZmFTeVqD080DPnSUzi3TkYmwGubWLHojYtgxdA6PxljDj3S
	 vQf+KLnWU+s8snWkHYEA9TwhWoyC3BmGXZDksm6cqR7Ei0Tr2z4TRa3c0Yrj+23R+ua6j
	 MpEmnDcc6hnn9XezRGkQ1+f05/ubcUHLzmzxpvYsj/PXossO/kwGm8icGqYHCV1v1KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BC+8kRI+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TkU2qPuQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39238606A325
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 10:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39238606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BC+8kRI+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TkU2qPuQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UtMD2612650
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 10:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=; b=BC+8kRI+UrT4J3hu
	8SeJvCchRjWVwBqJ4oqgZcxQlaL12uXkmjBcdpWkZxSDLQglm39Q0xlGCpEeP/KP
	vkcCqHvHS6Skm8Ps2BWxkF8rGJq/pt0y2ibDcnNOAvwEDrpNBJubhraifsDbVKSI
	MRZdiG3FYKqurnf6VN0yTDEFylcRvxIFV4Q/K7F7SWhbZLj/VdF+FEd5PuOj3IDL
	r9FzF2N38R96VEiBZ4o1nE1XTpusdWvyFiB3ZxdeZhl41ddBazB3xc4DUgWuBx0B
	L2DDihOWfhJlgxCL8hVD1crQiEHrvvIIqTTcdISKf1/MBi2MUpHBgU6zwIfaKHgt
	S1N0hQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qus5v3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 10:16:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949dc497896so960497685a.0
        for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 02:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033817; x=1796638617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
        b=TkU2qPuQ5Xw7JNhT+RM/NfhEmOJEbbew2vp/uJjac6t02dC7l94IBURwugNRBRcyn4
         PJ4hfjxOaBUIanbWlcHYrJJ7TstDB8ahZIOs6kx5JNyu49wHy2jKHVZ77ROxBoFE6XgZ
         amWqlCA4+UdSO8/KywwKQK+SGB4kwoxFQvnP680lvE/e7/6v9uz6N12L8SBm7bOgx1Am
         Q2auOjgmf2f50RDVuZWLsmN1znmGEjZkNsG2jfot+wDW0Bzutvp1L4uIO4wVHPgwaKSo
         ZmeJb7LpXa+49JEQ45wgTsGmNt9XWyJ57eDV0y6Ep3E4vPhvqhy0CZXJH9n1h3UTZIDG
         HKZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033817; x=1796638617;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
        b=ELzlLtbKq54pE5S5eoKqPqRSEAw7Xqqpb8ZL7ihB1fNZDu+/LcFRCiKn1vEo2sB5+g
         N5sS/gdah+BxjMHrszEUunEriXHKVSOfAEeEQ0z6fCML26YdB6jZA45L8v4w2m6xTcXB
         lZvfLGAHqsFJorlaTUNiz5KcJYJGajGYwCc40nJkZxFKB880BEoCIsr0tccP0jeJMlZ0
         Scb5kvO45CCoe5u/0Z8/Ub5ms/wUZVNhkmNmhH1rBT3VtliGulUv12fIeYMIG2ZEYN/F
         ra23axb9U4t8h5Pp0wDaFD6qoUuI6olBVv6jl01ayq6oJ0mGbMbHHS0bkYFAalxQYXq+
         iTTA==
X-Forwarded-Encrypted: i=1; AL+hErGrD9AzU2FnwPqqAEQFy5DYM68KsM6cz5vAuORSZoJR44InlustXPPhrre8+3Rz2ugkqUnHYJ1NPQkWbg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+LmxAoAci6YC9cY2TGcuHGJ4H8CzTFUwNdjinnky0p3JxTfQez
	jwqnNpYx9bVHhnz+Mlcri8+DdNvlMk9tceBxUgW1ltsAEz44fQeIK44vb3nFY2JIO8SsbqAg6Gg
	1pFBp+8cg9yWQvBO8nupU3AkTIzZqMqV6iDDEn6H7GICy6iE/+tLyID8QVVJhwyDVmw==
X-Gm-Gg: AZFdTZc39095iMjz4ySdTAcDUdJJSQZl/KUyllLJSTjG0Fe7e8Q5quVcUmr4cnzijsy
	TYKRbPn9kQSfH4BZSdwq7rdKqN0W+gekw7HsIOsMnwzVbKgQ8gHoXw1rkjzmY1dLE9D9j9SCDDF
	FCz39z0zdf+mt6u/d/TmVz8skvhdiJpsratBZ3CaCUVaJKvtQckzr1DiJSqbmBdID5bfLIcdh5U
	BRSMNrTTn+O+daeOFwpP3j2iqiRw1hy/eiNghY5Gx8FB497uaenksVDfxb9FdBiF6HYN3/yKRMV
	yeqKrgrRWw9IjjK5WKaNZfBf7TU8Sxh9MiVhjsLLIDJDpiadxwBFyJ22QNwly52mmRTJbxJ8e3H
	b2swhwPl489qYw/3q3f2m25h++NeOd5NI4YnXePjO9CTgODioyTftzgfFWZjwQpNgA37CFTiUVR
	UhHIG/Jw0PTZdBPSZ4pv70hMz0a1JOB07BhJ1SfgonyOLbn08uUV4d34e9Sp1DmA==
X-Received: by 2002:a05:620a:480b:b0:949:3017:1f91 with SMTP id af79cd13be357-949bab23b74mr5799394485a.48.1796033816620;
        Mon, 30 Nov 2026 02:16:56 -0800 (PST)
X-Received: by 2002:a05:620a:480b:b0:949:3017:1f91 with SMTP id af79cd13be357-949bab23b74mr5799390685a.48.1796033816077;
        Mon, 30 Nov 2026 02:16:56 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm960347215e9.3.2026.11.30.02.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:16:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/2] pinctrl: qcom: Add the Molokai TLMM
Date: Mon, 30 Nov 2026 11:16:53 +0100
Message-ID: <179603381041.18475.9152826261752552037.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-molokai-tlmm-v5-0-ada44435bdd3@yahoo.com>
References: <20261126-molokai-tlmm-v5-0-ada44435bdd3@yahoo.com>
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
X-Proofpoint-GUID: M4uGh3Rr20uAA6AEGHs2qXgwfsGAoKyb
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d4d19 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=EqrbEwyczv4Pcu1UhXAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX0pjlRCwtEH+r
 HeLvNe4kdQdsA5S0DNlGLU6nax0BEyVXRLBiF73Exmqz6ZJZBhQh7x73JBpUf/Qn9+8mO/MPYZ1
 evs/jRSd2A/vKCxZ/RQRSGArJU4ajGQFkoLvyhN2TRvqyBtLdEiSunduQIyvs9HeJtq4N1CdRpV
 QSQJ4VQemHsc70kYGKblJ4pv+KCPB7Si9JBr9TWct9p9vjwIEwRQKgqmZDawo6WJAN8DJUvuAwh
 UNE7DmWLka9fMzoNF/8ZYwmrFWhrF8l75Pa8xddcKLffwDftVXSuApqhlvyJZEUQCbaPW4AJFYU
 x5tHMijB0jFSnLmFtxyJlAAS3seJBZGNVICtlXWU674I71JirbYkIg0BTmgiBBPFvjWSyZzTq1W
 Q3+Ee/CsrJZXOVY4j4Z4h4jLlm7MPxQGYJoFvt3YhzxlXbA+ob0hjJU1/Nsdj+5ndj4vjxuuS8q
 fLh7ES2KyUrss6t2sEw==
X-Proofpoint-ORIG-GUID: M4uGh3Rr20uAA6AEGHs2qXgwfsGAoKyb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX/6TSnjw/R870
 w82Nycsruy3AazeST9wfSC+pcOcJ3Ze8uLh/RHU8k/DTaSIFlc9YC5oOoIVjsGXXChAhOvrb8kJ
 SqkxrgdWEj/+IgBUKT28/c2cgNS3WdA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1011 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300040


On Thu, 26 Nov 2026 22:21:56 +0530, Venkat Yadlapati wrote:
> Molokai (SM8845) is a Qualcomm SoC derived from Kaanapali (SM8850), found
> for example in the Motorola Signature. Its TLMM has the Kaanapali register
> layout, but 205 GPIOs instead of 217, the Kaanapali pin functions on only
> 29 pins and a GPIO to PDC wakeup map with no entry in common. With the
> Kaanapali tables a wake-capable GPIO interrupt is routed to the wrong PDC
> input and never fires, so this adds a binding and a driver of its own.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: Add Molokai TLMM
      https://git.kernel.org/brgl/c/80320cc78e49d7d718960d0ae150fb7104c92612
[2/2] pinctrl: qcom: Add Molokai TLMM driver
      https://git.kernel.org/brgl/c/9a8c5283696715329c3397cfc7902b109fa2cc26

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
