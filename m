Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444138;
	b=Gls6+Ly1rldC3d8C9/Q4S89C3+3h2+islDEiB1mvXILNAf4fyheazwGRCA75FSYNta3b
	 ZmJrLPl6aACL0M8OdEjW3QErKDREAuJ5450I7ixJLXZQNTnKi44p+4r/dkrcT5aFKTSFq
	 Q/yB6J1xCpxAixvQakD/yFWDAdamMRSmGKUXNmndQIa4Vyv8AL0wRhWiCCRP3b30aVPCu
	 2gIX2305+2iLkj+YjZv92qmlF/4fZrRlsJPAZpD3NRCPl6hLlAhdxZjK+aHFIFOuoUpFu
	 u/nFNDIolQN0PU0nYBFaLRHJWtyzYDjIoIWoE3msS/2m9EhSX6oBtsK8auyj2eUNdSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444138;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=cis1OUySl6u0+arONFhf40MC4jduUcy9qaOn94ys2CM=;
	b=pxiYWUJDM5y+JJWvBvUxSqqVD55IT3wDs4vGGkQF7w5S5LDd4ffxiB/BhR9pmTcZWAtv
	 AFFVP0oG16OE4WfT68QuzZjaMbUmrOZvzlBBhgmTxAkGfPpInK/RzHAPxUKiwZGWC4R3C
	 5chs1SXIOw8XIpdFoS1Ge7cDTA+pXnw0B1Cevh/iaVydhBf86wKit3Ap+Z8+RLI0KXHcr
	 PFRTRyJrwpNhzz0MKHrTKatuXqGXSR4lO64f7eB78kmjvkd8S8uZdfErz77x5TbWv87az
	 3OfYPYCQFl9ZyQWopgyaqJqIAquvURP7BY6ZZ6c79ssOzOrCZ0AIaTGQKVyab/Pjejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOAUFywt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA25606A31F;
	Mon, 28 Dec 2026 07:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOAUFywt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE8E1F000D9;
	Mon, 28 Dec 2026 07:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444137;
	bh=cis1OUySl6u0+arONFhf40MC4jduUcy9qaOn94ys2CM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=YOAUFywtpgfD0Pl0HCXVqYNoT4iucE/kkO7S+MLaWUfT+ba6vmpc5tMvbCWNd2UA5
	 9B3bkofE52qOitZVtxyO1dzluAXFX/T2NXKelaa2deEG1zevNOMlzXEngt+8LfGfBG
	 Lxl7UfmNZKQCz8+ME8SEwyHIEEfBLJQxy1WEBO1KgfHKN5jRsuIX8KBtDo7NZLbTuu
	 bsFNDOf/RtTufVIp6q14V6P1bEkYzEZh7HDCQonAnMgmTjp8SsALQtTC3g+qPYeB4Y
	 aJ3vu6GzE26RAeiXZB9dULXRXw09QJu+TPhR2lwhpV8QimKaC/e/jp2qtlBZU1S6rR
	 e01ywlzBFUZdw==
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
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom: Add Xiaomi Redmi 7
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261227-xiaomi-onclite-v1-1-be74722d614f@mainlining.org>
References: <20261227-xiaomi-onclite-v1-0-be74722d614f@mainlining.org>
 <20261227-xiaomi-onclite-v1-1-be74722d614f@mainlining.org>
Date: Mon, 28 Dec 2026 08:48:53 +0100
Message-Id: <179844413346.57310.3717658822737817295.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-27 09:34 +0100, Barnabás Czémán wrote:
> Document SDM632 based Xiaomi Redmi 7 (onclite).
> 
> Signed-off-by: Barnabás Czémán <barnabas.czeman@mainlining.org>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
