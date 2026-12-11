Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000279;
	b=VoRw92t870S2OGtio6NGg56lEPJ3Q9CV3h7mgylkuZtV3mHeJtSHdsT/jFk8RyrGdWsR
	 OKmcVFoyqIDxMO2m782Q0O7M89m8klL5aaI+MhArdIp0WMj1RPOThNBI++2NEwN2h+8Dw
	 XCHl7QF46lkslclsqesv9SEl9IaQ3dhMj0U5N44y8VgsnE2BkviOus692fwJKW+95IjR4
	 eYZ6xALAdUszbI0zPWRRq4fWEwhQmtN6I07Z+5WheG/xG1xEmgqnCZYO3e6imBs7yE2f9
	 u4ecVzT4j74i/geA9++WTO6W6X46eHmSBYE7jg91Rm2nLrQRJhBbjjxYFXF5fgPtCsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
	b=L0D8j03wriA80wf3igiLDbIIUMe0VyL4d+r7ZKy1hWAjyUGKMvsmFvGavuinYcAnY65/
	 ztHgGhhI2pfhMMCtJ6cbMU6HKVuHzqWKWccQIX+pVulRjf8dK5tfYXizupB7Hw4QKHjxe
	 dDAVqgE9jCD4QLY0K+u3RGv7pE+SbhlU/mSuHMLtpGEMQKzV4krrUJ/Lyo/x0jDhpIl9I
	 BaJafegzMTURLjCYdTrR4Dfd9I9fn7fD6Cq1lvu8rKk/mCFx0+US+GbjVO7IP6EVzMnXB
	 t6g1J9fB3D1RlkrxIPRFf58//xGoq2I8etHoRJKts84SLRXCYwE6Rg06WRD0Typ5QBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPfSBEzw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGjwVSzp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EEAA606A327
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EEAA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPfSBEzw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGjwVSzp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pDP91483945
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=; b=LPfSBEzwypEAVY9a
	N8M7J1g0FDaxEmn0YpUoItSxkjaVCSKcWyg6JZLDumqCr4+ShmUZ8+YKTgmMThzq
	Ea2Vk2Egg+ShH470Ex37LeKtrjXvrr0l7OIZdYYnGDOLT0huVu3jhYD35+7bb6G9
	H+eJ9cBqvK08UkRerwYMgJk8O4NCjqj3l9cadesmGdV+4/48WNubKOcEK7Awa97P
	uTtzu6XJw0+Kks5NpPq2DtLJAnYGUFq8LWiTnhbtpskL343VCP9Coksyf7Bh02jb
	itiZbSJrUFl4IC9dwOEUXb+kSYOey5hLSP3fzWLYU39iG1zgQooQz4rst7AQ+NwM
	PZ4NMA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhpt6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:38 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53630cded29so3211161cf.2
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 06:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000277; x=1797605077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
        b=UGjwVSzpH7x3nXbQvknuqm70F2vU8F7VlHNI2aAJqmriiRfjM1RR5neuVMucM9tVZe
         0OxfW5SGSb2Eh1y4jtPqOnaW2rAI0v1SncoSi0EETMGLctRnsf4mTIMdDIBi26Y0hfCv
         6GOH0L6Z8in76Vjirgidyr0E+NOE1WtABzyAq2roBX2tq+vg0DQWUjn2RnMgPR69JroG
         XN6XN1jNZNl0n8E5Uc0rc1qKmRnh0bL4uEM0kQ8611s7WDtejgHSPXSGx5/p7TscAccv
         /tF1SFanxtjO61ngB5V8XMfsiURDnqb+sfD00w/c/uksAKXcQhJs/jXPrvVwTrAQT1LL
         PeRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000277; x=1797605077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
        b=PyJXQK13H9GkkpKyicVUfDKuqJJ/jiChz9YRH4Iw/9c3YMMPWd4k/2ChiGj7EbdjQ0
         vUx0CW96TnkIa577mKpjgosaDo6Yfm1/ZF4kA1U8LwGBK9QQ0wRbnwvoLVnqz5iQzH5s
         JTI+q4q1eXCjmYUp+Kq3B7TgzJUQcnAsvo6blTo4NScHJZG7pV8uNqGV10CsrjTurbqI
         LAbvEClS8RU9eYk289pYIWP69wt0mKqAo+tkmmvW5+zMuLzsjEQA7nmMtsr3A7seN3Sq
         vWO4PDo1g2CQqgnkqYX0LDnp+n12YzhSl4206yHEQ5+VkYCk5NcZW/rLh4gFYK4efgvv
         H8xQ==
X-Forwarded-Encrypted: i=1; AL+hErFZOyfKMWFOARd3S2iCi0ccstn9JX8hM/yZDvfGXzuU9y/aB+cwAk5QqbEmpquM/KWlR05KtCbSmaXUYw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8myiKLqjMRpJgcURCdDjEw92tXCVnn1AkuLyTz2VlWB8/zhZ4M
	M3pR+pxM7iqC84pSn6/kds/56zAr5L83YBaseUOLvBahbY2SfbKRZ1Kd0CvWfAHaCrlwa0FN+n5
	QKd3JXG03Ey79NhwYS1FKbe0jSNMe4SEjNAfmygK2uAcouLSuLrtYwqlUoL3UWvl/Ng==
X-Gm-Gg: AZFdTZfrlB0BUk5N1atSntC7AE15S6xzfvcfirPEhZ5Y9D5FjBiD550ZTpUG1JIlcQh
	sgx86Fz3mBVhglerJqZPtKhKpUoganU2N/X2LqOfsSrisDdi0JPGNH+2nwqQbv7WXcXsHa1gRcV
	x5N/qmcw38pdlUMcw/vDi8McgD0DgxEbIU4CTIdBRZ1TGLLJ+nSo05Sj10TVyJfpKoYI1RVIrMR
	gX82GIvnY/i8lSM08qZ0ZCoj1lcFAOrAUiX3SPuTWUKOmu40EfVABrXYWk6womMWKRvj/BYZBdO
	xKfBPbRoSbzn/RryVRZOmoeh9uls7xAYb5CUZOF2PVkiEeIsdz4yD08YCum6NWF5Kr5EUNCY7Zh
	Kuj68I+zMlcfFg1SpXtutytT9PbWQtnxNZvtcbeCHxqWyrgFx3MQj3MEMx/zJvThQPTCvafI=
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr185509685a.4.1797000277543;
        Fri, 11 Dec 2026 06:44:37 -0800 (PST)
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr185504985a.4.1797000277035;
        Fri, 11 Dec 2026 06:44:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14987sm586265e87.13.2026.12.11.06.44.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:44:36 -0800 (PST)
Message-ID: <8146e28a-ca5d-4709-a938-c27cdefd7ae2@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:44:32 +0100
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
Subject: Re: [PATCH v3 03/12] regulator: qcom_usb_vbus: Add support for
 pmi8998
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-3-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-3-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: UuWHJz28p3TDC3tOx2easB4wjNlSzHvS
X-Proofpoint-ORIG-GUID: UuWHJz28p3TDC3tOx2easB4wjNlSzHvS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX0R1YbIZ8tT1R
 yTa+hjUht4P7U/e0tNJdi4upCk2kzLqMFMUcEE2OKpaV+ZD18E6gPzmki5MMLjGLnKJhi8unsuk
 0+QBC//NNIKGRrUVhQ+tLfRz6sg9+9C889CbzMQs6EWYVvd1jC0RVVQpHaNrDDdk8AQin80f7gW
 p2q3Nl7qzBOR/gZR2CKmYICNIbaCAWxyxlT4+8dmTVvgISvk9/JUGOpJJoM0kg/d6nSqEuzom/j
 bifZ5mBUf95uTp6q5sK5XeTtTlWjWR3sbxuVqWDL9Rfel/iEH2gCsRI/uFMRqEWQCnb1sw9ljWv
 KbBBVDnA4i0GGvvSVaQJxB6wzdDXnuscAHmVEJg/+E/C5cdnjQ4cFLq4rbeuvPjBlqulWJMKujT
 EGIudNIFYo++jd/V3P4fFfZYbUoa76CVbS03gXHL9YneAdQ1ZV3ptvEHhPVVJCgE4PWnJZCp7m9
 ok6lHerRrliR7j9Zunw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX7NKWPFPO2jWo
 Mpeaf8XvtGGjiB87O6yl+Bi1/5OSweG1OA4BDZeydrm0GdsM0Wqg1umyUzaYlo13QVee2QvX6uy
 kzKiXsAQQPTctpf//Kvuo0zUNBz06yY=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c0c56 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=rMP0T62nS4Xgn1Rp0PcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The PMI8998 uses different register layout, but due to the limited
> functionality of the qcom_usb_vbus driver, the basic registers are the
> same as the PM8150B, thus reuse these. Table of currents differentiate
> in steps and maximum 2A current. For more advanced features it'll differ.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
