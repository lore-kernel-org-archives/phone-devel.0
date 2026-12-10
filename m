Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917070;
	b=qSty+aorpysqiwV2errHNuQmmxinF8LUJOM2IUiHwS2fNITQgVgVjjMA9w8HyQRtdy2o
	 Qh2fDN3HhyZVXyrJOYlnSTD+aRoTw1hXvl9MkN7gY7HSrTQlsQD/9EHKW7pwdKP61oMXC
	 gjr2Cc95Q0N3PzY6EZb+HmCmT+kNx2rGYq/iC+hoyYTLHi0WugjjBab2tpMG08iFAEMwH
	 AJ6GzAH38BrAcZtOsJIoEGiviXZr5DKOMTzm2hsBxubfuQL7opDXlmkyWU5qO7JKQjdLR
	 byE59fLTs4pXpnoCAqeVzvCg2TLasCLAJJPLpjCrJUvDZ65mF0poIL+5fk2/btN4FEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=;
	b=ETiWKRAGztmTCEBbcvjx8Gw9V7AHXB8kIelD+IveZ6ZghkWkzpvfiKJudBS8gSncNhzP
	 T/8QLMqXFva985ZaEJS1oVREwoBdYmuI1V2/PFUQnp5AzDtB7PSqG65wuPzunad2Xtyya
	 eCVbTjczg0IFCkm//Zj9sUGifEOFNL0RvtQ9Q4cfnxtyYznVQxe/zWjarfwrUbzeW/siU
	 Uo0kPTH7YIKlPG010PnJYA6orroyziS8P3CoiQLllT1CftXtjcQJjMCb7qMCR5nZKAqsO
	 C1TE1Puat4C1IQgfbbhMiW/5kTMNQ4suLGQOG3J7HjAaU24jisB9la/kwcOJ1xop+Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nna25535;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8xGYq3G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B7F606A327
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B7F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nna25535;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8xGYq3G
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADMRax3749396
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:37:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=; b=Nna25535+YHPYcTS
	94q04qYulOfCDbAFs+ayqQIij/LRg+MJAGbsf8mQKtP4ZsfvgIDNkt7QGBWDWtRF
	OQumEyKhOrDSieZehk+p6VXcERdtVEjjx5g1CA4z6Fqw6wSI8f03f4bv5T9wROwE
	mwoKirRYNAlEYCFJJHz8u1rQ1vfOb/debCRY6eL272NlrwuR2wWv5mSfgp0TetMf
	JnzD+VANXezrej+ZI4LGTd3jAWYHfGwKdDWnkiduCxgSJFk3MRf+CFZhxgAnkB8n
	NzEwqm1k0HhtO+HhT3QK1dlhE4WNWkwDyBdFLBImyF1lzWZLpTIw/wMBkzOIqbFn
	jK9nig==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphw81-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:37:48 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc2c798d76so1108137.0
        for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 07:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796917068; x=1797521868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=;
        b=N8xGYq3GwqRF/Oq7TurSsRB/jumlNoi5ZquSSuQMuTNNMEMJh5UEUu4zgnzGiZgGwh
         d+2UHJ8qvvs8Q3uzy4OkCvF8zbBdhXDyBjNBGRMwEoOcGzFLFGOcjXMmYUITYLi5DKjF
         09EUqKc34xkUJ9HqdIXz1HmfNQ21/UemUA7x1c3VeM+6bgHC0sZx/Ss4Uua2Ejgit831
         BHlHmfxp08jdONXPaI8fywEcvTqH8JVhqWaOnXY/Zr/GeG1orUjg3U+kka3kWO/Bjpy/
         KXbnby6AWsgk2HBCEUc557rCD9loUNEX2BJzVEbRSEs04mnvOJqZExXi5nzlDa8YbxaA
         AhjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917068; x=1797521868;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=;
        b=lKfh5aCBGwSKSAbLReJ3tgMu/fOxZNAma2aE9x3FxD8qFosgtallxWlHvo4N01hPzv
         EAq5EFtSXnEUl23Q+Qv/D4GmUNsRW8V3D7kKSfTTaHhliPXJRyefy2qjlmViasToQI50
         oLBlCZQ2ZcW4rQPLyUL0R/iEiEulqbV90bxuVn6HPBuw1WPqOJFIRllgd/lNnD7aiart
         8ZqG1qvFZZzjW7JBHczc8DvO3SbHhNYBC2HH+f/pvsyRhSSHibpm/wYlMnD87R7NtSfr
         vxYi9ApmggcnNfIZIlpNKqDk4V0KH3WKvHKAWZmuqz4NcjNsYQCBkB3N/tvjJAJkceuH
         LA0A==
X-Forwarded-Encrypted: i=1; AL+hErE0wLGYBHU+a4WwLrPvDHn52RYqwe9RBGpElV/5G7Fnxfz4YPSviqpoev8czUhAojhNdz/tn3PUnJ/aeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGm63+VxhsmFsj4LWlZWGqcc9rlEsZjLVhY577l3BpuZvdWU4/r
	FOgXUdKRVaot5VVJXstCIgMTNHbARAnaLy+jiGYI1QdxaBIpZjkmlbocVI4qOfsAu4rwVQa0SkE
	eOarncEbMi3w6qNdXtbv68JstOq2l9WMc1ILWrbnnzEE/Qk/9gV+xXVhMnJG9UdQMoA==
X-Gm-Gg: AZFdTZdN/k1bdClLOcxeiqiQcArFS7EGl3ARTRSkXy2m0YZseNq60Y2eXAFeenetUNi
	zIIYEFk2znRyYSGMM17dC2n81vO7H/uJGmlAmQzKiFVtJTIJ02XvhaEo6C4QZaI84rlpwHxrDX0
	NlyazdAPIDz/I7af+0JAhkPCRH7Yh0+Gf6x/Z8LOrTt1H+DiZOw/pZYnJZuGh5tVFCc98Lf5FEm
	zFgAgcKWh0jBe0wMfvzjMfmZ6042t9HpPSTFKoLIjz7bsvuNgrqkLlL7HWcDYZUlYsiHluDSlBD
	flbleThSMFtLvfuIlfG6Wos51vwXo7wU/M1rlT2bLSbLgFWjrGDHtaEwVn6NiAe3/AV11ImnzVv
	PDGc+YQKxe/xW6Is7OlbzWEoFHtUbxidZhI9QmKk90kZ+m8kwSn/8czm6UBsVXAtT3dI/f+k=
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3585026137.0.1796917068039;
        Thu, 10 Dec 2026 07:37:48 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3585011137.0.1796917067545;
        Thu, 10 Dec 2026 07:37:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798321bsm204011666b.2.2026.12.10.07.37.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:37:46 -0800 (PST)
Message-ID: <f7e3f923-1ae2-4976-a825-8e57960b072d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:37:44 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sdm845: DP output must have
 sound-dai-cells property
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX5WNq5h/LwqVT
 iNB5QqkgKwbxxrDm+Y/tcwF60k7vsRmfxqB5jdPD2HUfz4i6vi7iMCz4PF/j/VFWJqbL8nM0oUs
 mKVe1kl4VflqavgOGMg1xenT7Oe+Xa3bw/3yu4cdOq8ewhWo3CQHiWf+oBgmUAHIx2CXGqYm0Il
 PtOFLgh2pqtfhGv9UJVLfXxVReSSZR1XXE8HcC1n4VEMKr4lusyUOktHxSwH6KqCELyGKg3+arH
 LDlhHUA/nodtlOYIP946LXdbx2+YATbce1dOPEhwjoKiigUboNxYQN1xxNM5feCY9P6W2m5MP6H
 cf8c47SFgeAS7YMUxYKZCGAdtBz+CDRV03LhNyJCMBLd7B3GMu/Uh6rmRVIIozFIUG7oe2x07dQ
 KvA4ViWw93yGiqwdvyLtISdrLfL1GnKVSf5RM5RmjpPU2P1LnsxxYN4ZzJ54wov3j90yah5U0Nm
 BxpsAuH2SuEZYMycLCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX0Axs4GlducAt
 L44IPk9qPe/sin+lvGpgG7bRoefP/Vla/UQPlDNAyf1/2MHyIX1sIz1drSN3Csha5jY7LrmAmfV
 qTi7/zL9vvq2QZBRaztG4r+Euv57pUg=
X-Proofpoint-ORIG-GUID: TKUDgyedBtg2faJiOJwHpwDQhdojZsM0
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ac74c cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mEtLixGp2UKio7_-EUUA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: TKUDgyedBtg2faJiOJwHpwDQhdojZsM0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062

On 12/9/26 10:40 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> As documentation says, every DP output (excluding eDP) has audio output,
> thus must have #sound-dai-cells property
> 
> Cc: stable@vger.kernel.org
> Fixes: eaac4e55a6f4 ("arm64: dts: qcom: sdm845: add displayport node")
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

The commit title would preferably state the imperative action and
not the reason

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
