Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219053;
	b=yRFLRwLzY6ykwzd4PK2qt5V1GJDsRWCHQT24UwzwXZqiGymcvTKUt1LQ9T51AHSkRa88
	 N4a3wWRn5cRFjd0A8oyZlc/LKqcjwyFCZsff0Qgkjn99JJUfRp906SwP1eSSXqsDeu7Bj
	 k9PFLfAdt8UmAt5DGDC9V5pWXq1HEHoB/PaP5S4sXdkIvhr3p3X4Wm5zc+SsHGT05lYfI
	 3HsQdql5LlfyOvse9iTOKSOqfCF9VPHPT4gbthGag0hBF6iFYbHa07qUER4WbWarZMuFy
	 817chtylzaEMCoW05BFe5Qoyc7s8OnjtLbjy//SwenjORpVhJUTwvBwAQZDUQ6q3+4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=/RWYoRKKKUAbSoIMVIysxVJFoG6OMH6gbqNU9bMDfzw=;
	b=BTpdSYm3ir1sb9xNkgvUhhTDVNEVzpnbvWBDIwuzM19+9ys+tKV7Joqb6uWGN8fg91ox
	 lV325O1bbVzMxaVESB04/6AAWtwTverKotsJVZ10LIIAVMxbzq/rV9kZKC3McNqyjmepd
	 FAGeDT3AhFHbb5ZtDJ9QpW+bTofTV0/CMxyUASLYsDs+rrAOrdtgZN3lyt79zjmw5U9gr
	 q67C/yLSNvVx+kwYRXxehzsLu+1rHOlayU1WUOExlOHaS99RSoH54UJx2HRKJdPYVo3oI
	 m/vaJ5f06lMj4iJ4HZTNbP8y77x0r7cW3Znzj9jbm0/aMxGZ6ffu/R1G8jnJNhz1RTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9gB+spg;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3729B606A331
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 03:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3729B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9gB+spg
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385c497bf94so6799808eec.1
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 19:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219052; x=1797823852; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/RWYoRKKKUAbSoIMVIysxVJFoG6OMH6gbqNU9bMDfzw=;
        b=d9gB+spgGty6JeaOk+WjljbvAyylaWcKCkBhoC4hUofTFm2ZVhLwzwQkSVTPcG9OxW
         K70fQQja8upvrix4qvyO/2q6lUK6eBsIXU+8oE/lmsCZBDGCfXdQEYSyQO+LNBch/O5M
         1XdkKh7JS9nKInmwbaBDlulM+ZTLLAEgRstUt6D7CbYSCEjrQpJHTbPcI9mtqZhS62fL
         3Uc1Bb3KVF9Z3et3PR47GtN0e0FNk+NmEjohHyXhPcaA2a1ihO0y9qyYQAh5VdhrQNDi
         eQMK+Ov+afvcFYWK2asNZLcCj12hT0235mSzzxV0Maw2/pRkmWjiI84m4y7dq5UN8nde
         2rfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219052; x=1797823852;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/RWYoRKKKUAbSoIMVIysxVJFoG6OMH6gbqNU9bMDfzw=;
        b=v/+G+RWdem3O6GFWYefYElncJE6vRWdJqbwFmr4pYuS4dNlDUrR9h9EZNCPHGIUI5T
         y2H/XCmi2Dba27XnqD/d6TIMp9u3IYW4ZnkR7Xk1mBOMFN/CfT1m/8vg3UBeCndThQR5
         45hWkss03kSNO7qhqjVKoYbH3nYJFygr/1UMAcuPIR8aQgb0jp1DNOExcW5Ra/7tuTdW
         BGQXfSo44l8Hj60rVdX79bs1DYYTY9VBLMRwAgflTJ0dW3BGWMX2OTXPygQkFx5Me3Lu
         IDen2zjX/+GTt8yeMI6rzdepgzY7CdhbOC9sNQcbBn0rlhAOxjJjk0Or5h+TWofxTE50
         BgTg==
X-Forwarded-Encrypted: i=1; AL+hErE49BOCEhUfUY8IRGxKhZF4oIkN5Av5gmIhDJh1rwLh9l55omatZgY3dfTRBrRAZEDaFzjDuDv0tdmn7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8JCXDV5WBmbuZIQgjLO7wlQKk3CgNB6MJGe0KzvoYNfNwrvRK
	r8G4EZKucBI9AcLrCuZTRK8fiHE8UZRTsLRgczAL1y9Acyj+SFz7jluo
X-Gm-Gg: AZFdTZcEUqaWRPTRnz5+O5r+VLhJgRvxIJPdPUkBlFlnrNGZ2O/+4rmpvvWHzbCKVe1
	v/sgeSnHTMldvcUmwlBOLwcGNd6Ttl1rc7xPI2hWrYa44FBRu6svzZsPAy/79ENJtyLIAlSgaVK
	86S8ec8etv1Vz8FP/VOPHrjozE3tTdGwLmTDcmy5sOB+IkrV5o9zKS5bOrvpxOh7ZvuyUuVof+j
	hoLBwpyxrfdQuV4kkoMffawEd+twU+xb+4S56syUyYDBBne+vIWF9JZCp4YwG/Lx2+g+xuRVL0B
	oCFZJ8Na/a5HMNSlJHgaCq5XK+E/E55YQ2rX3uChs/jHsc2D+Eh5ra/E7x0avJ9GIKKJ8PqBVmQ
	xhdPKJxdYnlsKZ6FiQd8l1qsdGbGGV4Ps8eS7/AcIfVLLvlrfE6Gjli5ZN4f8hKiE5c0nGGctPz
	KsGewStrWuxxsYjoj7LoeaHLUeE0qYdaqotZww0FwRfis0j0oKR9iw2GnaP4+0UcXner+BfFSL9
	AFZvV8/T2rBrHoozeYxAavpuS79mOKiU20q0kqtJGdd4XY2Vz57Ft9Zgs0Kx9XoEntUTGVIHVlu
	BC42oD+cXtlrry2orZ3wGLF0COUfk6Wos41Xg4I8ISNcBTE2o5CSlRDoEOblyNHOHXVF
X-Received: by 2002:a05:7300:cd91:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389f5f906b8mr6992745eec.0.1797219052189;
        Sun, 13 Dec 2026 19:30:52 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm24535467eec.0.2026.12.13.19.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:51 -0800 (PST)
Date: Sun, 13 Dec 2026 19:30:50 -0800
Message-ID: <369d682f9cbadb0fce61958073eccd75@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Henri Ommer <henri@ommer.net>
Cc: job@noorman.info,
	Frank.Li@nxp.com,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] dt-bindings: touchscreen: trivial-touch: Add hx83102d
In-Reply-To: <20261201195456.12571-4-henri@ommer.net>
References: <20261201195456.12571-1-henri@ommer.net> <20261201195456.12571-4-henri@ommer.net>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Tue, Dec 01, 2026 at 08:54:56PM +0100, Henri Ommer wrote:
> Adds the Himax hx83102d touchscreen chip compatible string.
> The hx83102d is mostly software-compatible with the hx83112b.
>
> Signed-off-by: Henri Ommer <henri@ommer.net>

When sending v4, please put the dt-bindings patch first in the series
and CC the DT maintainers and devicetree@vger.kernel.org (using
scripts/get_maintainer.pl) so we can get a DT ack on it.

> ---
>  .../devicetree/bindings/input/touchscreen/trivial-touch.yaml  | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml b/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
> index 6316a8d32f39..d0ee79ba096d 100644
> --- a/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
> +++ b/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
> @@ -16,9 +16,9 @@ properties:
>        - azoteq,iqs550
>        - azoteq,iqs572
>        - azoteq,iqs525
> -      # Himax hx83100a touchscreen controller
> +      # The Himax hx83100a, hx83102d and hx83112b touchscreen controllers
>        - himax,hx83100a
> -      # Himax hx83112b touchscreen controller
> +      - himax,hx83102d
>        - himax,hx83112b
>        # Hynitron cstxxx series touchscreen controller
>        - hynitron,cst340

Please leave the existing comments alone and just add the entry for
hx83102d to avoid unnecessary conflicts with other pending Himax
patches.

Thanks.

-- 
Dmitry
