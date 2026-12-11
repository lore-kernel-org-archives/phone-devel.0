Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986692;
	b=ZZJJk+qAI0LDfQJ/ILSfEDyKBVmznWFkXy8SajCxYVStUqxjdRMaeDVsshP62uGfoNfg
	 mW7T11c1NFMGaP215PtMTG5NaJEvORz9VmVuiB0XQ0sNkZpCXjcYm8pIwK2qqiJS8B/2A
	 2B5xxyVSUF3EKtW8Ydn/T+TUcnly6SE4NHVZscfuSFJy0rktNggCKEv2U+CrgIfxfpF+F
	 MiuBQz1CM+WZDeNL6U5eRvU8imUdsYP3rwt7cYl3G2tmW9I3p0nfF73zO9AzYm4zfppHe
	 zCKe6Hp5W6LYiNRhDqsmi/KcL8dOSVhRFuGPy+dpU0bLqkapym9kDQmAmDpa+SS0VHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=;
	b=NW7rVlWHtitBL4C0AU6ZVgeiEwjel6A679U9CWVOe8hpK2vqsne4nmII2VM4Ds+8NUIw
	 J+OnWzSfmMADz7rxBokq65/NX1oNUd5j+etmMsMuJS0nQQshGWblazXOwygjCUhZ2bcWP
	 E3t6M1o96M6cjV/sFZi/V9ad7L9/Xg93NlIKvvPLHHbtPkvwdjTZuaRlcuX5zCEX8W0mO
	 7YCX/DLio9Vzfppmh/lSykZ3YkPSSr6A6OatQhcpamNQQ9+cR8fSzC9G4pHcbCI3WOqE9
	 fTiRya8hmsqiXV8ohfrCUv0h/g02SKsEZaV+RglwS+TxC4p5Z+wXu35icqyAAdQHXOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kUnXkfqp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kEr6F2k/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F457606A325
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F457606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kUnXkfqp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEr6F2k/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCIp074233
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=; b=kUnXkfqpdh29MfcT
	POrPfTkyjId9ZuI/B+esKtYgDqG/i6QxnQZ2RRaOOrGVUNdF9EhqQCg2xzJuds8w
	7U82eWZIxlvkZOLuezHrPQxTcx5vEiFfGQy93vivFiGeJ/Cb6i98YZ3AGasUUKoB
	NEKoRjgX5IUEK+69evArwxUTdJy5ElKsy7KDmN4jTJZAk3P8IxPJK8z5TnSl6nDc
	GKT/Jv2KxSRoJPMXxxbET1GcnsOG3XqMkQh7Y5MdltFu3vOtZvl1JFYwKgtbv4pk
	9B77najUZtaMElFp+KVjQ5tXJvUkm/HZXXUjeQ9cNnbHSpB8jYHs+w6g4dEPhMTY
	7EGVqQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt910gf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so2217261cf.1
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 02:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986690; x=1797591490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=;
        b=kEr6F2k/OyhE5D5654S/frhHNDkprasd0o+lPkfP3PCJTlBb7M0cIcuU3ME5wu6v55
         AowFGal/HOnU35JbhDD77KNRkk8B29MqD0qbroniR30QjOeznz0hpEVPwj4AzsvHSf5k
         2ScjY1F6v5Z8FxcWc4IeGss4DG4xrL/v+sWB9tKpNkQJONetOvGGF5ymTcN6DrCiY77Y
         soewszW+hhcSJXx8aCAGeRCDLB6DVzSpGLmelZ9cQhlpyCX0rKrLrm+wJzBdoUWlFu/p
         cpNdzDYE36HKlN83GVPnuE9Me1pXQ4yv98EpHriYzC2UxXS4w6vP10AaIc+4KSAgfRmz
         0WSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986690; x=1797591490;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=;
        b=FE6XvSKFb51k/sUZsaB5sNnT99as4v/SKLA+YiTM4QKk6DjU9jF61X4+NS+o6GbWR5
         8rzBD0wI1Il/3Gi+18lJDmR1/1si0NXU1UKQTF3A3vOhvKoauk1Imcbf00PzYvQ+zMDG
         QCjsae0SosUAOcmCKCD9QelxGGZFwJkg8ZqkyPtUsA7GBcaUEtIeG4AAk8mublm7RF9i
         W871uC+Xpb7WdKucjwRa6Zv1FNaIZnv64IpWbLyu/ONNechqsbgv7EnqqOzM/Yyq93QX
         duZcP0uFXx6PzH1ip0NFG6fJ9u3CmVEY8hZoveRs3OmDeqvSE57dHyDxdFshsqiaVGV/
         Nexw==
X-Forwarded-Encrypted: i=1; AL+hErGGEhWqzNezp/uu6sjWXHxpzeHA6+Wg43chb8wIkzezKzTRZk3NmmUJismlokq9Uw8u8Pz+YsUxXMhA9A==@vger.kernel.org
X-Gm-Message-State: AB4q+uE3IGhUdkSplOHdxURRHp/9a1wchGYrDedp8lq6qkc1E576SUxv
	H8qv765dUjTWfIqOo2/P4z0eO6U1oBu1M4O2QyFW+epxIlxSKNO42xqTel5Z6YVXpTL911DMp9r
	ySaHP2XUUu/d74gFQ5Wa/CT80WZKcUbScefcZxS6OFwI24ASw+JRx6lz/PgjP2ti8Ag==
X-Gm-Gg: AZFdTZfWI6HEgw+ib/ITc1uHs9OZTBEw3BWXeQ40T0jL8jYUjUwujt+90bRMryvEj7y
	f8L0GlpnxROPt95H1Z2eiaVBWddkyTuzFuFJXXk5TIDrQRb4IlRi6Nn8S5a/SZ04v6lTWgfBN0M
	4POiwLZByPsq7XvBnpH1yulEsI/N5HXM30Xao4D3JSKaKVxK4akbm4B7A0FwSZv2fHvW8LHlWv7
	zjN25NjpdEfBmlJI4tErHZFbpKDa4eL9E5rI2+HguUM+iXeKXaRccfFqhf+o/ab0Zi+OPuVzG8/
	+BPAzJVvTckThRsVL+5YFgymXHObKE3VO7pu5qRb0nay2z84NzwsM2fGBG8X0LIdv/3ZSwQtWZs
	s5Y3+QfcJeJXsq9Js5ChDKrsjpeX5Y0fTJqzQuB9wtjjAvz7rt+p8mvItZyWV+FKc58uTdxU=
X-Received: by 2002:a05:6214:238a:b0:922:f0e7:5e5e with SMTP id 6a1803df08f44-923e56f22demr42302986d6.4.1796986690014;
        Fri, 11 Dec 2026 02:58:10 -0800 (PST)
X-Received: by 2002:a05:6214:238a:b0:922:f0e7:5e5e with SMTP id 6a1803df08f44-923e56f22demr42302546d6.4.1796986689343;
        Fri, 11 Dec 2026 02:58:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab10a8sm67506966b.63.2026.12.11.02.58.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:58:08 -0800 (PST)
Message-ID: <b592d187-4495-47d9-aa24-151ff12415de@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:58:06 +0100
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
Subject: Re: [PATCH 1/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the
 overlapping AOP image region
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-1-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-1-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX1TDr3zHeVqRB
 pEnsByPciRNfYSy4PjB2p6yicCotTYBPoyiZ9vgCIuMO+IcEe5zYPiEoVAWZVNLCuRUfc8wKlm7
 X2gMK4qb+p+Zr7iCe0O4DIPHs3+kFuY=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bd742 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=xOfRrLWsdAW57gVit7sA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 6brhQZv0okaLqxoquJcaMfeoDIoUfba6
X-Proofpoint-ORIG-GUID: 6brhQZv0okaLqxoquJcaMfeoDIoUfba6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX8k33QblVkNzl
 0ITDkVI45brUyVzQt26J0s2whTDCHU5bJT/RPb1VtlYaTsQwx7PXnONmiZCeGVI0Nn7ARWHVjnZ
 YaxiApWz7boR1igfIDGRYoekPrJxjp2uVREt4oT2owYGprGX8+Y1vSrDi0pOMRv1LNyblnBiJbS
 CNb9XLcoEqLocQ0g1zEUra0sVYdx8EjZvsxuFqImBRvfhY2JFf/zT4x2jq1lHe9LPDb4sNr6ipU
 Y/eZG0ftRudxh9iPh7TRsryJ01UyYmClWNlDGPu+u4noib6cXAySY/d1nCrlIhEQf8okjxF7g3d
 1cJ2VrigzD2BhSmVcWpe/VGCaYdhMrL4Vbm3me+FL3A+4sSkpz6EX4iXX55TO1WIztYtwuhaAzw
 H+J643YCx1wxgb/p+JYf1fVNKZuvF6eA98I9/LP1M+ZX0B07M7Gp9uGLcyMcOwKElt6pcOgxu0y
 2hahyLoGxYcPdPb1nWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> The AOP image carveout at 0x81c00000 lies inside the xbl-dt-log-merged
> region (0x81a00000-0x81c60000) that sm8550.dtsi already reserves, and
> the kernel reports "OF: reserved mem: OVERLAP DETECTED!" at every boot.
> Drop the duplicate; the memory stays reserved.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5

This tag is deprecated, checkpatch warns about it

> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
