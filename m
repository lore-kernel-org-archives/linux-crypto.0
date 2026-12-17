Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509308;
	b=jfYFzbVyvb9jFIxAt8f1hgrUHyqVujDxD6qcCRPvaBxhEIvkM1vrudCBXTMGWwpCBlEf
	 q50/3h7Ivgn5+R53zcBFj4ZMx2/kQfaTVbbS6QpJRfeR+0y0AedDiWJhb6k8WrHjqQjdw
	 A2QaD+UqzKwudt3HOgkxEx1R94N6vfjMbUrVHM+CMAvn9/8NApJOTZNW5kf8ljK1jQ5AN
	 cgbKAf9jbDelUCl5/+fLfeceFNlvevTzB2dAR34cWA7qRb3J/WIbFmmJ6maoUxccwgjXR
	 919VzfOiVCuK26F/ODOGE3OmTXu6RWSwHFHWtt2WfzEGnFeCzPCgYkfbwsfkW6k5Kmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509308;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=J5fULCqu1kIu2xjpsioq0uPgskM6+jaG0PNMkPQeVMc=;
	b=vIkNMeTp4t/3Vk9smOjtzTSEnfziePx7Ty/EzFbTDIZtUFBh2JybERGM1UbAETXevVL2
	 V0RZ8e4uibWm6Dm7rGz9GH6EMJ+QxG5n05AiAa3GzuKUlRljyfiIMZGzsam78FOp9VA3R
	 656odgpLLTg7h6ispnxzhcR+kqeyaDs85BTzxv/3MlKFmeVzoQiQxz7EpikNVNnU46M/l
	 cYlbeSvicinJVb7/Nkq7qBpiISv6EJB5D2K4uAaEt4BZexOqE9IbkKdlD6ZdcEjMJUPwB
	 Bnur4nuxSoi6WPd+V31sErpNNACpBTy2WR4rBXGa1IXLXVFlpu+AoagFr3WyjLFrFLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=XT9fWEU0;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C507606A31D;
	Thu, 17 Dec 2026 12:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C507606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=XT9fWEU0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=J5fULCqu1kIu2xjpsioq0uPgskM6+jaG0PNMkPQeVMc=; 
	b=XT9fWEU0vveQJRrynRaK/iH+4FGFWbCwbvWwFxEE4B0m8wxxoWcl4rWLdW0yDAM1kAII0swinHt
	c+jvhS/HnCHJGfOBCC1KUu9d/KQsAQvkATLGJl6++HMj28+vVXgKl6n/vKSvN6xUKEp88Cx/0eAdU
	q824jL1XprLuGnzwGlxtIZ5zOAMFcOCMKQolMmu8izrZCeGxS1rLgcIOEHXnn02jBjUGYn2U8/Ch8
	2Hy73kSsuvpf5+u1+Ruwak35jAdVMIptki3K9FieZUUVesBgIeGAVCHyDADNUL3ZWh6wdhIKhx9G9
	y8lG7ej+2iAaVBAl2lITUxsZtGR0hMP/llPA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAHX-0000000AJug-3aL7;
	Thu, 17 Dec 2026 20:08:24 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:08:23 +0800
Date: Thu, 17 Dec 2026 20:08:23 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Gokul K <gokul02k@gmail.com>
Cc: Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	John Allen <john.allen@amd.com>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	Sean Christopherson <seanjc@google.com>,
	David Rientjes <rientjes@google.com>,
	Peter Gonda <pgonda@google.com>, Jacky Li <jackyli@google.com>,
	Atish Patra <atishp@meta.com>, linux-kernel@vger.kernel.org,
	Tom Lendacky <tom.lendacky@amd.com>
Subject: Re: [PATCH v3] crypto: ccp - Do not hand a short INIT_EX file to the
 firmware
Message-ID: <ayPQt8p5a8bi8E0M@gondor.apana.org.au>
References: <20261209065317.151360-1-gokul02k@gmail.com>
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
In-Reply-To: <20261209065317.151360-1-gokul02k@gmail.com>

On Wed, Dec 09, 2026 at 12:23:17PM +0530, Gokul K wrote:
> sev_read_init_ex_file() reads the INIT_EX non-volatile data from
> init_ex_path into sev_init_ex_buffer. When the read returns anything
> other than NV_LENGTH it logs the fact and returns 0, and whatever was
> read is passed to the firmware by INIT_EX.
> 
> That is deliberate since commit d8da2da21fdb ("crypto: ccp - Initialize
> PSP when reading psp data file failed"): the firmware is expected to
> reject invalid contents with SEV_RET_SECURE_DATA_INVALID, and
> __sev_platform_init_locked() then retries the init, which resets the
> non-volatile state.
> 
> A short read is already known to be invalid, so do not depend on the
> firmware noticing. Zero the buffer instead, which is what INIT_EX is
> given when the file does not exist. That takes the same reset-and-retry
> path, so nothing changes for a file the firmware would have rejected.
> 
> This is hardening rather than a fix for an observed failure. It came out
> of looking at the INIT_EX failure reported by Sean Christopherson [1],
> which it does not address: an interrupted write leaves a full-length
> file, and a length check cannot tell that from a valid one.
> 
> Link: https://lore.kernel.org/all/abSWm4wyY91I4zf8@google.com/ [1]
> Tested-by: Tom Lendacky <tom.lendacky@amd.com>
> Signed-off-by: Gokul K <gokul02k@gmail.com>
> ---
> Changes in v3, all from Jacky Li's review of v2:
> - No Fixes: tag. Passing the contents through is what d8da2da21fdb
>   intended, with the firmware's integrity check and the retry in
>   __sev_platform_init_locked() resetting invalid state. The changelog
>   now describes that instead of calling the behavior wrong.
> - Link: instead of Closes:, and no Reported-by:, since this does not fix
>   Sean's report.
> - The code is unchanged from v2, so Tom's Tested-by is kept.
> 
> Changes in v2:
> - Fixes: named d8da2da21fdb instead of 3d725965f836 (sashiko-bot).
> - Shortened the comment as Tom suggested.
> 
> v2: https://lore.kernel.org/all/20261201052947.2306233-1-gokul02k@gmail.com/
> v1: https://lore.kernel.org/all/20261126092001.2099312-1-gokul02k@gmail.com/
> 
> Since this changes no outcome for a file the firmware rejects, I am fine
> with it being dropped if it is not wanted as hardening.
> 
> Tom Lendacky tested v1.  I built this at W=1 with
> CONFIG_CRYPTO_DEV_SP_PSP=y, and confirmed sev-dev.o is not built with
> it =n.
> 
> Not covered: the write side.  sev_write_init_ex_file() opens the file
> without O_TRUNC, so an interrupted write leaves a full-length file with
> a new head and a stale tail, which passes this length check.
> 
>  drivers/crypto/ccp/sev-dev.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
