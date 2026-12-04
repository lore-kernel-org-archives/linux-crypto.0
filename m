Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364593;
	b=ErMQZ8afKJ+UrzZ90tbRHKWm7oT7tv2GzIXb/UCNi/E3eDsPliuQYCDtDKnUz1uUzk7l
	 uiTdPf6TOnrTX9bagjXA4UIwki/2oCMrcv68+4j4RVnVa+tyDPDJzcV1JHrVlW0bZFi9q
	 MIznF/1Q+q8YjKwdpVFfHewjifVvhj8wVBp9xlOLyk7SihJF08a8xerIi+v+oqMM9lSrU
	 /Gd+xh7JySyVo93x0bVeLagkbGQP04mxXJHfCqXyv/V2vHGB3Ytlb06HDOaD79QCEKbLz
	 S2616x3DQOwnujyRW88lT8gnmDR8WmPpPUcOtEe60LVMRGbdUzeJarNuBb8hB4JmuGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364593;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DFoLUPf/6/4gve80bhZgZd/DNgpFmDh4DzN7hmTs7tQ=;
	b=sjEFXtmsRu1t6ZoWN0gvwPup+ccHsw040caWHWq0xV4evZSGkMDV4xJkQ5Vq6LnVbx6f
	 ocbJcKqj5ayIM6IDBgf69uiUHeGSW+Mg98wmgWpsq4sbHqKJ7+H7ecaWR8NWEOQra91b+
	 rNuBcHfx0u5/Ld0+CZ5dksqSVi8K5OiN/mFMGyHt32A+/kTd5dpVFiCGatI3iWEKEeagd
	 GYOhq691qn7vDF8Wkmf0J0Zf/P+HtVhHchcD6coNG5kwD43NMn98DrCuQQJAxuloiUfjS
	 eIo8oQLtanx7DNmMt9n/xCl9zAWzO2TsYUonRm9ro82lMzMixoUBHKpLhS1z3ECiEVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=OllzNr4i;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396F9606A32C;
	Fri,  4 Dec 2026 06:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396F9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=OllzNr4i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=DFoLUPf/6/4gve80bhZgZd/DNgpFmDh4DzN7hmTs7tQ=; 
	b=OllzNr4iSd7Uj0HHQIaRtYBqYcY5Vi7m0nYW+/Zjs+Hfghc6RJmWYK348ROkhAGdWPLUivKTN0i
	egQTckMsj9xH7F7bO+wt9VcEzV8bdo8uX1yKgfz0yOxoazD4NHvd2LiVtecgMtVJJZW/P7EJWnspI
	Lda9Rx5sq8XbdjsHrzFfuTRrA2SrhNd3mC7oWNS291n3oLiHfQMTd4O9NooMuzdvDIKDY8gSXRUj8
	bAFqNi56mjHggUW1/ReY0EHuCk/KVst3rI/Z88h+HO6XiIfRyxOZ9Zz3pAzQhsB0fTiNWTdLhL37l
	0AAo9STg2qcfzO2xa4NVk5/ToBr1OuqJB5Hg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xZMUN-00000005FKo-32R1;
	Fri, 04 Dec 2026 14:09:48 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 04 Dec 2026 14:09:47 +0800
Date: Fri, 4 Dec 2026 14:09:47 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Zhiqi Song <songzhiqi1@huawei.com>,
	Longfang Liu <liulongfang@huawei.com>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: hisilicon/hpre - fix ECDH
 compute_shared_secret dst_len requirement
Message-ID: <axJZK7b1kzyIJOWg@gondor.apana.org.au>
References: <20261124130105.1735019-1-rc4d5a@protonmail.com>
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
In-Reply-To: <20261124130105.1735019-1-rc4d5a@protonmail.com>

On Tue, Nov 24, 2026 at 01:01:27PM +0000, Ryan Prinz wrote:
> hpre_ecdh_msg_request_set() requires req->dst_len to be at least
> 2 * ctx->key_sz, regardless of which operation is being performed.
> The generic KPP convention only needs that much for
> generate_public_key(); a shared secret is conventionally just the X
> coordinate, ctx->key_sz bytes.
> 
> Both in-tree callers of the generic ecdh-nist-pNNN names call
> compute_shared_secret() with a buffer sized for just the X
> coordinate: net/bluetooth/ecdh_helper.c's compute_ecdh_secret()
> allocates secret[32] for P-256, and drivers/char/tpm/tpm2-sessions.c's
> session salt derivation does kpp_request_set_output(req, d, EC_PT_SZ).
> 
> Bluetooth reaches this unconditionally and fails with -EOVERFLOW on
> HPRE hardware before the peer's public key is looked at. TPM2's
> session code would hit the same failure, but on HPRE hardware it
> never gets that far: the same session's earlier generate_public_key()
> call uses a 2-entry destination scatterlist for its own public key,
> which hpre_ecdh_dst_data_init()'s existing sg_is_last() check
> rejects, for a reason unrelated to this patch.
> 
> Found by Sashiko's automated review of a related patch, as a
> pre-existing issue that patch doesn't introduce.
> 
> Fixed by requiring the curve's own coordinate size for
> compute_shared_secret(), and using a bounce buffer for that case:
> hpre_ecdh_dst_data_init() DMA-maps an internal 2 * key_sz buffer
> instead of the caller's, and hpre_ecdh_hw_data_clr_all() copies the
> X coordinate to the caller's destination. generate_public_key() is
> unaffected; it still requires, and writes directly into, a
> 2 * key_sz-sized caller buffer. areq->dst_len is also now set to
> what was written (curve_sz or 2 * curve_sz) instead of reporting
> 2 * key_sz.
> 
> Fixes: 05e7b906aa7c ("crypto: hisilicon/hpre - add 'ECDH' algorithm")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
> ---
> v2:
>  - Fixed a bug Sashiko's automated review found: moving the dst
>    compaction/copy-out into hpre_ecdh_hw_data_clr_all() made it run
>    from the clear_all error path too, where hpre_send() failed
>    before reaching hardware. That path now only frees/unmaps;
>    a new copy_out argument, true only from the real completion
>    callback, gates the data-touching steps.
>  - Fixed a second bug Sashiko's review found: areq->dst_len for
>    generate_public_key() still reported ctx->key_sz << 1, which is
>    wrong for P-192, where ctx->key_sz is the 32-byte P-256 hardware
>    slot width but the compaction only produces 2 * curve_sz = 48
>    valid bytes. Both branches are now curve_sz-based.
> 
> No HiSilicon HPRE hardware was available to reproduce this. Verified
> by building the modified driver against an unmodified kernel tree,
> confirming the module compiles and links cleanly with no new
> warnings. Verified the first fix above by enumerating every path
> that reaches the clear_all label and confirming copy_out is false
> for all of them, while remaining true only on the hardware-completion
> callback path. Verified the sizing and offset arithmetic in a standalone
> test across all three supported curves (P-192, P-256, P-384): the
> compute_shared_secret() minimum (curve_sz) and generate_public_key()
> minimum (2 * key_sz) come out distinct and correct; every
> read/write offset used by both the bounce-buffer copy-out and the
> direct-buffer compaction stays inside its respective buffer; and
> the corrected generate_public_key() dst_len now matches the
> number of valid bytes the compaction produces for all three curves
> (48/64/96), rather than always reporting key_sz << 1 (64/64/96,
> wrong for P-192).
> 
> AI Disclosure: An AI assistant was used to assist with the
> analysis and testing. I have verified the vulnerability, the fix, and
> the test results myself and take responsibility for this contribution,
> per Documentation/process/coding-assistants.rst.
> 
>  drivers/crypto/hisilicon/hpre/hpre_crypto.c | 82 +++++++++++++++++++++++------
>  1 file changed, 65 insertions(+), 17 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
