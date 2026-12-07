Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611204;
	b=K1JBChKo3HayuXClp0m4JdI0WLofVaBm8NeFPbtEMJBIQaV+k28jIjCprHiLXhxRHMWy
	 ViXxvLQ7TMFtsXRRWP7aGwJ4ugJkTEPj+xYbXTpcSVswFGkc8rT6kWJ95ipdTBwV/hfzB
	 /Gyo2nPtO/YsLfIRibxdRhh4AyBGWQkF8v8vjMbYAWmApVB/w6CNELsVj9aWGc7+5Jb74
	 LWxxU2gpABpRJrSm/OSEFNEb8TvGM7Povc+opAiZH8s47OxILNxlQHGzCfto16DCPO+H8
	 amlKHJbvbR8rCk1mQxAkJsNhrdWyoGvktNfTcq12y1vyZp6r+lm39F/NfadDlm0jPKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611204;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZdgmcO34H81umYOuDsrDHGLEFaix1MreARgOFVYPZ5w=;
	b=2K1tStxhhhZOKy7UX47tSIvmT5UmdMLj2aZd6l0uXWLeWkmfllcQJ6VGXOrp72omx3Yv
	 Y+qKthX/7XHi1T1DR4B2rmgfjPhVTm3QHKFSqhCPjL2CH/i1elNxJWk/Kpb2T1TbwM+l3
	 5VRewqsCuUt57bKlT/fR+rwUwY1/FfuQMyC3ptzRfbU//d+NOFYbTLuxeo38+/MKHuaaQ
	 KOY+ovXyuK0VGymVFfWrrL6hKXg1hcgOs24QwUQripv6eAU0AzREDPHHUX0eEMuMozfhO
	 Qzku2fPAWSVkdlFVQGG+2Br7/e0B0VlTFr45lhaunBt9hlcSxvQIX4BD1tsXR6j5RSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=YuOoQ3D4;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FA1606A33C;
	Mon,  7 Dec 2026 02:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FA1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=YuOoQ3D4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=ZdgmcO34H81umYOuDsrDHGLEFaix1MreARgOFVYPZ5w=; 
	b=YuOoQ3D4UjnW4Z7cAQ23xOT5mr3Dvj6LkxYd5+LTsQCJqBsTQgjmL3A47/TAexcG4iLbL7HeLol
	cqcDdFeJXXmvlXbzxEHFzXTooOQ8uLK4aRHF9R1sr9k66kU7vAtIzaI6figs66h62xwNJIIgz1dBy
	drqy07UUmHm3iIQ0SuZSrlCqLiul1qPyNQWo/T4mL+8xX7e3ljQEcqTvqTFfvjyEI4EYCaOrzWcn2
	b7s7x1dAvEFj1qgf4MepJn6LdhcPXfWZj+G6y90wtFprmqaPAbBktFwWXPhYAiD0gKDLT84pfyiYu
	pd4QUGCuPjl8Iy5Iz9eTRfey/lxeSD+4v0BA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaOe0-000000067vz-0LCV;
	Mon, 07 Dec 2026 10:40:01 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:40:00 +0800
Date: Mon, 7 Dec 2026 10:40:00 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Elkin Cruz <elkin@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
	irogers@google.com, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: sa2ul - fall back to software when assoclen
 exceeds u8 enc_offset
Message-ID: <axYcgKtzWDaHGHO0@gondor.apana.org.au>
References: <20261125222503.1445426-1-elkin@google.com>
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
In-Reply-To: <20261125222503.1445426-1-elkin@google.com>

On Wed, Nov 25, 2026 at 10:25:03PM +0000, Elkin Cruz wrote:
> In sa_aead_run(), req->assoclen (unsigned int) is assigned to
> sa_req.enc_offset, which is a u8 field corresponding to the 8-bit
> SA_CMDL_SOP_BYPASS_LEN_MASK hardware command-label field. The existing
> fallback check only tests auth_size against SA_MAX_DATA_SZ (65535) and
> the unsafe [240, 255] packet size window, allowing requests with
> req->assoclen >= 256 to silently truncate enc_offset modulo 256 and
> corrupt encryption/authentication offsets in hardware.
> 
> Fall back to the software AEAD implementation whenever
> req->assoclen > U8_MAX, and compute auth_size in u64 to avoid 32-bit
> size_t addition wrap-around.
> 
> Fixes: d2c8ac187fc9 ("crypto: sa2ul - Add AEAD algorithm support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin
> 
>  drivers/crypto/sa2ul.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
