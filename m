Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939526;
	b=Q/Pw7CUOAdS2P5MW9Gmj27qqF4hdSpt3XcKxBBKPn9ZoRaxsY3e5SRQcVSmc3B33Vr0d
	 abBEdpMCgldVnMpnrtKwb2kaX6BE0X43FpYR1r+4GjKX+Ha1sBUTku6/QMJAI5YwI5LBY
	 uuLEdn2C+goLG2uZmZjlfwuN87/m4299/8RurklBM4YZmvfkQ7ZdfT6m6LgNl+5aDOAqK
	 i2rE8ZJHj9SLZLwL1vUl231htNXaQh0G5xRdlWd6CQ1tSkJ7EEs4kw+htG993uKZbfScM
	 tBsPXb7IYYgduqTGtxIZdrLFMMTnAjw+wE0ZQeBhXY7ncTCo4Gie6fm/9P3m2dfTbuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939526;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=hgLSFFW4x7HImF2JlDOaPhnoWn6G79V98W+choo6780=;
	b=D/9Hkw8uSQRK3Ugqd9mTVvRl6/ZQKgGjpxYGyDiTpUv+BE8BYJTtXoQRHKF6maYGvctI
	 xZGNgD/krugR0bqUCXV6dWAcTwkxGOheY5IUydo9xD7jr1W/8/AVU/LrD8J6vIFdVC0pE
	 XuzcPAdRxAtEse+TG38y9twx0NW6K2n2aUxxIlxD1TQUPqM3TJcmGq1Si22vRgA4V3SCx
	 dW6TK1qGotZzQxWH/27RW/l9Q1vzYPoPBGYfSqsnWAXyBQfN8aim3BxWW3wqUMmPZeCZb
	 3D0odBv5FNQWUUmWU26jNlW4qGsJR5XGqaP725YbeOu8dld/HBsPNicZNI6Nhk6qHfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D04606A6A0
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 11:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D04606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f1cf7d8e5aso206564e0c.3
        for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 03:38:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939524; x=1798544324;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hgLSFFW4x7HImF2JlDOaPhnoWn6G79V98W+choo6780=;
        b=nziC26D/iX3IgcmoD+GjyY641999hA9CZWpS3xoX0Kyu1SCNlZ1JZH1jOVgrSKrceC
         EbJ3mrFNSXbo2svWPjzE2PhYFfgNnIcZ3vB73H5242clp69LtsYtJdRJmUYLoUbQnAes
         MOx03yKIQTgp2CkmvimZXhinFuUkbozDeL3zlAmwNMLMmI3THDSWAsG++pil1bGxx0iQ
         zczzsS4a3LiJJHEN3n7ftrp53wUDfr+dHdIFTy8GZNX22hd2PkrA6dGjxuLLEFeGWmZc
         DkwYBce5P7VAr4BH69D/30B6dZ9EgzLQWQafZyaOunTNPL0Kax8ZUX/Xg4LK/6impIl0
         PVQg==
X-Forwarded-Encrypted: i=1; AL+hErElVsuq9OgBJEhrr2uzhFQBLMA9B4tXSSXEuJ5MYiVniGhzWlqWly5OFNGE3UFEB3Se/+2jGp2rWqr0Cj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTzVvGYrOyjhnj1GqwXmR1hWMUQg8N49nzpGzGscdDaAXsLJ30
	/c8wMaIhvtBSRrHyG7WI4NpWsDnz/FQ3FdYMSouI/ikXFNeKh0N3aHOOPnknuakl
X-Gm-Gg: AZFdTZfOJTr2NJQNzH5SRiKzjIFoleY05vCx6cAuhi80rodL95CQLexmAzOWuVwx5CD
	UZJLUHyG8Qastjrb2+vsDNlE2lgshisMm++I0Lmu00De2xySgG8cGZFliKpswEu2sPeHrXaUE4s
	iMr4IR9KyWOcFVk8z3jeePrxH7E6kRKLv0CvuMp6g4yWihbNd6UYhirpmRT0hE71xmsZv7vbP+0
	pEwVAhGKG/6Yu2rWu47m0CcM6rOhYXeisexPHClRUzWwuAhIwIU9Yc4ExEbmc2KTLbRkl6KGizR
	J5whhvWf8/A6TQVgpP+VUkr/Nzn/x1zlcUO6Cn4eVfOhUhvJmAYdLpy75iVGEVCde9JS0068anQ
	vCpVsPPlDvUtX8IgtctxEfpQYK8jOJIFDs+cPjJx/Ly2WeYVXLsK+MmxXXqfJjPTQkMo47+fOtn
	B68lNyuLNV5PFy8uUw1R/W07WWYrfG+VaiK6VK3PYK7EfbDDeqbHjJjBMHBM3IBxdp0S+VwPqz/
	vJKAUINEdG5W6XRar4MguYpQX9oKaRgKsSRwZW6x9HxUkjqaFmdL3eehkTFfPpWAs2DnrY/Er2T
	v4NzhPk4SD1GoqxoPU/oHF4DVb4+oVVLDbTeCN4uBwaMhWFcgiX2ItawZ7FQ+UJHG1EyGRSAYu2
	hnqLoFhAwazhA
X-Received: by 2002:a05:6122:884:b0:5f0:3a4c:dc1a with SMTP id 71dfb90a1353d-5f1f4be486cmr341581e0c.17.1797939524246;
        Tue, 22 Dec 2026 03:38:44 -0800 (PST)
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com. [209.85.217.47])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9011f54sm3023554e0c.3.2026.12.22.03.38.42
        for <linux-crypto@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 03:38:44 -0800 (PST)
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7cc81984fceso196787137.0
        for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 03:38:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGqtwvOwnaTKwtUv/HdxbSP9gKTEce55630hfbpob+LtQovrnc8byxZ5KlG+A/Pa0XCBbCtjY3Ce5Bdb7M=@vger.kernel.org
X-Received: by 2002:a05:6102:c91:b0:7a5:7282:1994 with SMTP id
 ada2fe7eead31-7ddc004cafdmr339535137.7.1797939522462; Tue, 22 Dec 2026
 03:38:42 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103-async_tx_dma-v2-0-3afc7c59362c@nxp.com> <20261103-async_tx_dma-v2-7-3afc7c59362c@nxp.com>
In-Reply-To: <20261103-async_tx_dma-v2-7-3afc7c59362c@nxp.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 22 Dec 2026 12:38:31 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX=PpXyeDkY6Z2XtE856S37nnW-D6i4TiG0reCvQ39bKA@mail.gmail.com>
X-Gm-Features: Aa3M54pqL5jXAhHomzN4kPvi9mXp2oxHYdPm9AFeqs__nEQVXH6jmdkAFiZRYmE
Message-ID: <CAMuHMdX=PpXyeDkY6Z2XtE856S37nnW-D6i4TiG0reCvQ39bKA@mail.gmail.com>
Subject: Re: [PATCH v2 7/7] async_tx: Mark as Deprecated in Kconfig
To: Frank.Li@oss.nxp.com
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dmaengine@vger.kernel.org, imx@lists.linux.dev, vkoul@kernel.org, 
	Frank Li <Frank.Li@nxp.com>, Dave Jiang <dave.jiang@intel.com>, Arnd Bergmann <arnd@arndb.de>
Content-Type: text/plain; charset="UTF-8"

Hi Frank,

On Tue, 3 Nov 2026 at 20:57, <Frank.Li@oss.nxp.com> wrote:
> From: Frank Li <Frank.Li@nxp.com>
>
> The async_tx framework was introduced to support asynchronous RAID
> memory operations and DMA offload engines that were common at the time.
> Today, adoption is limited, most clients use DMAEngine interfaces
> directly, and the framework's dependency-chaining and software fallback
> features provide little value for new users.
>
> Maintaining async_tx adds an extra abstraction layer and ongoing
> maintenance burden while serving a shrinking set of users. Deprecate the
> framework and discourage new users in favor of direct DMAEngine APIs.
>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
> Signed-off-by: Frank Li <Frank.Li@nxp.com>

Thanks for your patch, which is now commit 05da8499983c6ec8 ("async_tx:
Mark as Deprecated in Kconfig") in dmaengine/next.

> --- a/crypto/async_tx/Kconfig
> +++ b/crypto/async_tx/Kconfig
> @@ -1,6 +1,6 @@
>  # SPDX-License-Identifier: GPL-2.0
>  config ASYNC_CORE
> -       tristate
> +       tristate "Async tx core (DEPRECATED)"

As already pointed out by Eric Biggers on v1, this makes the symbol
visible to everyone, so now everyone is asked about this deprecated
feature when configuring their kernel?

It looks like adding a dependency on its users

    depends on MD_RAID456 || DM_INTEGRITY || ASYNC_RAID6_TEST

instead seem to work, without complaints about depends/selects-cycles.

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
