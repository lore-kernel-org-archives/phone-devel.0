Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851263;
	b=hZqyMNB9xQRiMy3Ugp4UMVmiPMbH83GiPoXgZvvkj7iucuc1J0qRRhod8TQJFTKLw2QZ
	 EOCa5AecMn1+bkMM1Hulvv3wN24wKABvSrPpPOfCInyKFlGDokgVnBbf+xYutUZ0wdQJ5
	 Br9nZ5pEVinxgYFlam/pmNJhG8iiqXd3S6uI4VdBtCjDbno1dvcu6j63mOsz844HirYxO
	 Xg9n2JjC0Jcb44Z60QcuN3786TFuTe9nqgSlSmFqjDq5ZMIK12QgLtqsLWjXxSeMA7i6H
	 ruWUyYHAkjfVvegXOtNNIWMeeOmwt0et4YcFpP+9x7NivLqS+UTaS6fvvcmPQ/3LtJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851263;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PipAvh7T4+1SG+Zk3FI1H7jBq4l0HWKNYXnryfVEPEM=;
	b=SPaH6YtPLvzZgFx+wt+w2euJbPzwQL7H9vQz1qJDMfDFKKjxPDOwIK6+KkRDNdLiy+HX
	 oiOYk8wcu0Xt8oaqH8Hn1NY9E6B60YHge6YEQxhPkN8BgHLpYDJgF45YwwbLvS/2a6F3J
	 J1YsLnTDwdI6jU8SFrJufJXVo7C9gEPeOJADF3LE2Op2IbEvbThrn0oBhwsEUntLwuGPA
	 t5wp5ruiKVOSs4uBJV3CEIqc3uN4+MnO1Vc5gQuTClbtmAqPrlEWlmrP8aE3mTAsCYKTz
	 aKX6dklp3oS/ewUkMmRqC/YCBzWUYhjKkYLCqVNeV9q1d2h9zL4qqlVVtyUsVVfXxjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvOn53QE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA41606A31A;
	Mon, 21 Dec 2026 11:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvOn53QE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 027C01F000D9;
	Mon, 21 Dec 2026 11:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851263;
	bh=PipAvh7T4+1SG+Zk3FI1H7jBq4l0HWKNYXnryfVEPEM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BvOn53QEUypuAL2t+YdOjUoOq1qwI2vcNTitGb6cY4KD1nhsHr3plH1f63344ZFbD
	 sJJVnjChY8HqOJx30VzHdXe7AHh5RIkbfZkifwVVrPqTou8gshrJASO5iDiUQKiZyL
	 PiinLAxUQPkdEKBjoZgEG3U+IKAc5eYredH4EyNMFh4UfWQNm16zavTeiHw4SeRQpu
	 CFSSqZWocssxbIetgyGXzXKsrAHUFWs+SGbw5WZmEkiPAIrurh9eM1zM5mbeNl4g2M
	 h7tUWYhRF5u9Fkyb12nuCTKbEnZyjIzyus/h/IyRxyif8hHlGRGI+HKsLgNggf3EEb
	 zlcYBHYEVK3WA==
Date: Mon, 21 Dec 2026 12:07:40 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Vasiliy Doylov <neko@altlinux.org>
Cc: Frieder Hannenheim <git@fhannenheim.net>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	David Heidelberg <david@ixit.cz>, David Sultaniiazov <x1z53@altlinux.org>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht, 
	Vasiliy Doylov <nekocwd@mainlining.org>
Subject: Re: [PATCH 1/2] dt-bindings: media: i2c: Add ON Semiconductor
 LC89821x VCM
Message-ID: <20261221-waxbill-of-perpetual-admiration-20eeb7@quoll>
References: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
 <20261212-lc89821x-v1-1-6cf5f1e1f5e0@altlinux.org>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212-lc89821x-v1-1-6cf5f1e1f5e0@altlinux.org>

On Sat, Dec 12, 2026 at 11:04:06PM +0300, Vasiliy Doylov wrote:
> Add devicetree bindings for the ON Semiconductor LC898217XC and
> LC898219XI closed-loop autofocus voice coil motor controllers.
> 
> Signed-off-by: Vasiliy Doylov <nekocwd@mainlining.org>
> Co-developed-by: Frieder Hannenheim <git@fhannenheim.net>
> Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
> Signed-off-by: David Heidelberg <david@ixit.cz>

Some complete mess with DCO.

Best regards,
Krzysztof

