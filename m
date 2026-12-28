Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444177;
	b=y9qLpc+mxszReYHWLrog+GMi3Ib6NfQ2PamXOfiqggd/e0P6en6jQuFU0ZzucnJhz2ac
	 QY6vXR+Pzk0TZ9y9ByVC7hxRXN1ri+Pfafi/CXjZ3gcfKnkj2+QsslXBZBkag2DsRoxEy
	 ne2JTk11mNe6TrBb3OQlojfkbaC4/f5aSOSSXdtBTdep0vF/kIfzzZ8ZCZvF8gfcgQicP
	 BqV/YRT6vbq4x2Zjy+CTBjmmYpYLNoLtEOHRTGCnoHtHfrH9ptwoQk1YMml1qi9fC4k78
	 GOdkK6Hkc0iqmemk846myO0AbxeA7VlpPtBexg7D8jzKyZyoeVkCkhoSFvMSvwdzzOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444177;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=WHJTNTuBMnEKy7wma6v3lQfh4h0TGa53QnZ787yoHwc=;
	b=u4eW+emYWCQ72bH98Xj/LEe6O9DAywv/JMZNpqa0nTAzYWoEhCtXZNqzZzC0a7McKdBY
	 9j0I04+od7XBw3BbvMYm9KiZ/G+rCx/uwgCKoZISRRoXPDyfreRYWvooZ1AbpYov8ipX4
	 myPCn+qhht0lN61HNlewCRoAjooshZ055IuQmWkBSkA4gcHrvjAGA7Eduuai0XejPBhNb
	 nF9fvpGKfDRyg6tKfiZ6L7SWfaiipAPz94TvDGI50wgNtGKSZUmZlTpjP6SH6r0sIGhil
	 K9ix+sg74i0UOhYwSPBTzqeQXW1BIVNPmjLhcBkzj/wmYNxxAHRqJGVJHSBfNV7j7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2Vempw8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FB6606A31F;
	Mon, 28 Dec 2026 07:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2Vempw8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CACF81F000D9;
	Mon, 28 Dec 2026 07:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444176;
	bh=WHJTNTuBMnEKy7wma6v3lQfh4h0TGa53QnZ787yoHwc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=X2Vempw8TSO72BO3iPzcU7lif87GzRFSefIkU43kzStDkW/4zHapA+onGWYEIz+q3
	 5aGclhTv7OjJvR/wtWWXs6X9AlVLommF3fZsS2GDY9Hg74EVS0QDgoJi0Rdj1jUkvx
	 43H+7tnEWdJVv+CpXSvbM1bbOaoXkYJKYOcJ9rUcxhDahPS55HaPfi8fid9w87irFi
	 ZDovDdVcFDmXW8uIqvB2pZxz4Btj8I1P1GPa2yrRTVMdNljnFPgZMBa/nBTViiz+LS
	 0H7f62KBAoM9GX/VqQI8UowAfOc65X2wlzLY6T6U2bCndvf851+ZK5FyAXp4QTNSir
	 WXb09z1/SVpDQ==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy A70
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Giulio Barbagallo <giulio.b@blu.it>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G . Piccoli" <gpiccoli@igalia.com>, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261226131203.15121-2-giulio.b@blu.it>
References: <20261226131203.15121-1-giulio.b@blu.it>
 <20261226131203.15121-2-giulio.b@blu.it>
Date: Mon, 28 Dec 2026 08:49:32 +0100
Message-Id: <179844417208.57310.4246239910004752811.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-26 14:12 +0100, Giulio Barbagallo wrote:
> Document the Samsung Galaxy A70 (samsung,a70q) smartphone, which is
> based on the Qualcomm SM6150 SoC.
> 
> Signed-off-by: Giulio Barbagallo <giulio.b@blu.it>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
