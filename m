Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974329;
	b=jqUfikvl64iv5VIwHQQKL3fSb7FTLM/TL9E5EZMoAhFC4Ljeq5R4w9VdtNGAeYnqJtJq
	 MA0Q13tfB6Ug4fhO7uVqOjtJvU4MUCPHUsG4NRR9XbkJi+1NqMsrM47JgtxK6kv9Q+v5U
	 84frc6R41k1QToAPY4KI4WZIP790AwgPNLLTsB3QqWyNRKVOYnNK0Ekz5q6yEYHRpHCgh
	 WwK2nPXMFLhwK/+ydMi3tgfTxwzbPF6NT/8GXdIBAyKYzv7/pcC32+3xg0CnwAgdMw836
	 PIKQL0G1R5ITJVGtbJ8aa5QzghGYI1a2t1Tnr8qscsWSmdauXqekHdWsqg2+ZWlVcxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974329;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b3/EEntT4yJZD1HeB3Ea8x/xRx+QmGITzWZCHp9+DSI=;
	b=IEe0vrZleW8s3s7IR1LMs9HLO5sgEK8pZ6MEokRcyYM2DFOjf6bEtb3p/ikIkDXOROyo
	 A3HIjU7tWqhDaardABvFabLsT1pddlFeHgAdMOjBUY0a/1skyNYZPsPO1Rl9it98Tuibu
	 64Z00ako7TCvGkgpQKmJUSHUJUi2ZGavv6mJ3Bsd/tDeDPtl8Jz4E1gyPwxxT1HbIalWw
	 1BMBqupzqrHmMd38GPoj4TZS1Uqni64ISZSKrtvkjtKYJq8jomS8Mv676VbepEtc3QnkN
	 Qps40ZW1OFOA8CAiSOqGC12rUE0sVq6jKxqTSJVeNOcm7lqeQrqVutqI/O8vdcly7Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GGDpIRA/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BD3606A33B;
	Tue, 22 Dec 2026 21:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGDpIRA/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC4AF1F000DB;
	Tue, 22 Dec 2026 21:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974329;
	bh=b3/EEntT4yJZD1HeB3Ea8x/xRx+QmGITzWZCHp9+DSI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GGDpIRA/XHssYmexy1xuYrPSkC2gRFlZO3g9JipE6H3ZZElqR0Robam/k0yjx7qJY
	 /qjlBGIcw0lz88jl2sl5FTA+j8hQolcyLdOfT6MHB1xdeb4PlOahwg6dIFPMeD+728
	 RXKcpmOA53/oWbOD37u8Tk/kVpXxEW/98qABWIUtNUU2vOGRixpF8BAEyvP/dyAnqN
	 EdDK774dbccZEcPGUIbhRJSMR4UH3WLh47VXS+DfsfunIg2CC4oXIZczsLwgLLtL8A
	 zuJ+oMGC1BjL5HDKkfJMOJ4dUrz3ak+KlkPvft1ionjCAzx+g6HIB0WJ3BOR5p7z9D
	 SDfOa1k+z0pBw==
Date: Tue, 22 Dec 2026 21:18:47 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>, Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/7] crypto: mxs-dcp - Keep the state of a hash in the
 request
Message-ID: <20261222211847.GC1103432@google.com>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
 <20261220190011.313877-7-tomaspaukrt@email.cz>
 <20261220194742.GA6798@quark>
 <1L5.Zr0R.1Vp80ygTzAJ.1hABmf@seznam.cz>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1L5.Zr0R.1Vp80ygTzAJ.1hABmf@seznam.cz>

On Mon, Dec 21, 2026 at 06:42:01AM +0100, Tomas Paukrt wrote:
> Hi Eric,
> 
> > This sounds quite critical!  How were these bugs not noticed before, and
> > why doesn't this commit have Fixes and 'Cc stable'?  And why isn't this
> > driver already marked BROKEN?
> 
> It needs a fairly specific situation to show up. You only get wrong
> digests when two or more hashes run at the same time and they are done
> step by step with init/update/final. The driver keeps the state
> between the steps in the hardware and in the tfm, so the hashes
> overwrite each other. A one-shot digest() is fine, and so is a single
> init/update/final sequence running alone, which is why the self-tests
> don't catch it. I only noticed it because I wrote a test module that
> runs several hashes in parallel and checks the results against the
> library.

Actually, the existing hash bugs are even worse than that:

- Concurrent one-shot digest() calls on the same tfm are broken too.
  dcp_sha_digest() calls dcp_sha_init(), which does memset(actx, 0, ...)
  and mutex_init(&actx->mutex) on the shared per-tfm context while
  another request may already be queued or running.  That corrupts
  actx->mutex, actx->fill, and actx->alg (zeroing actx->alg silently
  turns SHA-256 into SHA-1), and can also skip setting rctx->init.

- Even a single digest(), update(), final(), or finup() call in atomic
  or softirq context sleeps on mutex_lock(&actx->mutex).

- export()/import() copies struct dcp_async_ctx (including struct mutex)
  and omits the hardware state and sha_in_buf.

As for the self-tests in crypto/testmgr.c, they are primarily designed
to test the CPU-based code that actually matters, not drivers/crypto/
which is known to be buggy and must not be used anyway.  None of the
drivers/crypto/ authors has ever cared to improve the tests, AFAIK.

> Honestly, I don't think many people use the hashes from this driver.
> It's slower than software for small requests and for IPsec too.

Well, maybe just delete them then, and actually Cc stable on that.

- Eric
