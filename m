Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120420;
	b=mLBRyMs/oPHKOkfsoTWwWuUDktKhmOFv0pZ/OcpC1vG/YY1ARGakZ5FHHc2mZAT/BvO4
	 wtNHZKpCPXqOz9/TKCJRjW9MqajbPCNKIdxzR3BHCP5ZovyrjknSSE7yFYfGroCfi2L/x
	 HApO0gUu1wj5kkCp49tmDpHico3d5awc7BT877mRTSRFc4Yg32P0bY8+9qPcMnhnreOvF
	 D6FfubwQIX6LjSf65U9TL4mBtraQd4fjEMnYhlcJtzICfsENBtwbzenGKWPFRQxx9V+TS
	 Z5BvvWs5kxxACxTt3MISNt8lR2seM9iVxDWvD6aMgnFvwue1XB/zcBc/NRVh8Jv70vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120420;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/4GiIUIPSbgIdk+aC71aQcXWGlZT4h7WsOHUzDL71Lg=;
	b=QG1rbWLDeAMjrxu2C20evw8ue2bkOXnAxC/bCFON7qQeYDjKmv5ByfZWsLlQ3RAi08zu
	 czTRmbErVpCmcNpuQMS8+4IwDOTG9cHj5ciCrTxOjy82k6i96b4zoHDC8QDu+jPYYQmpo
	 1xT+V66cWxvmO9B8BYfrsWTjiZe4RsqT0oepYUaxn9zpyc59WNtHQsmCHcr+QRBw/r1Yn
	 Gfc0p7rRY5J2NV1KLveSVFYIRs1ByX8yLh9EpRWNyXAP1TYLSPOEE65twDunm/y0zEn0O
	 0Wcxcb8HSBgxFND0CaPGfON7F8r3qCV2kHfpUBTHqtiH6mvbz5l2ccYBSGh0rPzcdkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUpJnG7a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31D3606A31D;
	Sun, 13 Dec 2026 00:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUpJnG7a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FDA11F01562;
	Sun, 13 Dec 2026 00:06:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797120419;
	bh=/4GiIUIPSbgIdk+aC71aQcXWGlZT4h7WsOHUzDL71Lg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CUpJnG7aCd0kvZxmqfB4JdidS2zq9m9YEyLGAb+s5KTYlkvL1OzTS90HFingrIfDb
	 4m1098Mh/XufP6KPrdZxVRajyN4/IsY8fg3Q9lMLOQSP2wAUKND/qZ0ugr3saxrTic
	 Cc5raNV9aPbzUY89lDl9QP2f4SS7NvVMNlfjIrQ1muO55xKKDi7r1vgPjfkxtlj14W
	 gIeyJh0ovs2LfJjh0dEe3ws1ddvYatGHIciexuQcJJWTefl6LIYQ1xnAkZ9zwork0Y
	 8p7hlO6onPQBccHBaYYFS9rO/FLusRIdolWpZoac9/aURCgIOT/LF7SWxG5ZMJ1qbm
	 BMlXKjpAztcvQ==
Date: Sun, 13 Dec 2026 01:06:53 +0100
From: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: David Heidelberg <david@ixit.cz>, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Vladimir Zapolskiy
 <vladimir.zapolskiy@linaro.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Todor Tomov <todor.too@gmail.com>, Hans Verkuil
 <hverkuil@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, Allan Siriani
 <allan@fatecpompeia.edu.br>, phone-devel <phone-devel@vger.kernel.org>
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
Message-ID: <20261213010653.78eb7817@foz.lan>
In-Reply-To: <202f1240-87e7-4f6d-b594-172248c2eebf@linaro.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
	<03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
	<202f1240-87e7-4f6d-b594-172248c2eebf@linaro.org>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Bryan,

On Sat, 12 Dec 2026 23:02:19 +0000
Bryan O'Donoghue <bryan.odonoghue@linaro.org> wrote:

> On 12/12/2026 16:41, David Heidelberg wrote:
> > I'm afraid this commit made a slideshow from imx519 and imx363=20

> > (downstream code, thou still, not shiny ccs driver yet =F0=9F=99=82 ). =
=20
There's something broken you your e-mailer.

See, the above line was actually:

	> > (downstream code, thou still, not shiny ccs driver yet :) ).

But you ended replacing :) by something that causes Patchwork to reject
your message:

	OperationalError
	(1366, "Incorrect string value: '\\xF0\\x9F\\x99\\x82 )...' for column 'co=
ntent' at row 1")

This is a 4-byte UTF character that can't be stored at the
patchwork's database.

Besides that, you (or more likely your emailer) shall never mangle the=20
original text on replies.

Please fix your e-mailer config or switch to another one that does a
better job.

Thanks,
Mauro
