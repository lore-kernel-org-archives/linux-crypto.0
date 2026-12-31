Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798679801;
	b=U/xHHodDr0A5OJVyIfolD8HoP9WTy2rjOjQ7Eg9TcbaOviYUsjI5pAtpnIXlq3/KiGli
	 QrN3qmU7aDImWzcukYFypM+nro9OdKd5uDmmdR1c813hfo6zBb0U3vNINZNby431I0xtK
	 692fiWdp7xCWKIqsjTGeIUwiOBuP2MtehQ7BB9Z2CICBh2VYTHYEqhAaKihfZUsMxxvg/
	 Nq2HlDllLptMQtK/y+UgtiKt+T2dvcJjURz2h3QjpD62FuehvS0ASh70ih08uj92Xwd9K
	 3MGR0soD0HCOmR1seFwBXNHKPAGW6f7HSP/khVfh4JmNKrMv5YDifwWwKYEPWg+0Qfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679801;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=XVuhXkstJqxv3h8XZdMY1Ie6b3rVvNkvqy35y5HKwc8=;
	b=eQDF5ZcmIhuF652/dZ7p/N2Wc9YTS2DkMmHZrEn9Is/Beuv7krnNbz0vLv7A8IT41hti
	 G4qLLuREZ6U7h75lrwHOedFg/TOZqk2WnfaAtTmdYk4Bhxm7EP2O1pc0IAHaDNII3HYYr
	 91J4G0Frpq5ZO2H5xAPWhdcaew6HB3MlXSNI0halWXEoNIPbJz+H5vNUnSbzP3TrW/+jA
	 CWXgZ+/UwsHW8ROl8CVmMKwBbfBd27WHvXX8wZNTXxgrQW+CPqyWPeQgjW+2TEfowtKSP
	 +iFuKvGjGT4WYA24A/UwT0rIJuSPLqSEWMzwSmE/EXS0+6WURwj/Im/JuVzGjw1dJSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=BC10UMqu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C54606A31F;
	Thu, 31 Dec 2026 01:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=BC10UMqu
ARC-Seal: i=1; a=rsa-sha256; t=1798679778; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=I4Dx+3hdE1knee3Oz1ipvTE80q8z5etapovwu7clXhQDc715mGWRIuUs2XECxu2Ik3HNP6TezqrsxWKBHMb9RhRrQyvGBfCyyuGTX2JFSnPpUombZWJ7U6WeA0ecxL0AxVD0G0lu6+BYlLa4USLlb2NXecGRD1ef3W/7MHO6dKs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798679778; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XVuhXkstJqxv3h8XZdMY1Ie6b3rVvNkvqy35y5HKwc8=; 
	b=RR+HtQbocOe0FIR5Z74NdYVtMxphevBsnOS/mJxDiJfl8SV9iCSPn6ACQc7+WdVTyYWKCemirW807BQ2UFu5WvqFlfrS9WqdcwLmYK+TSmnwizVMckpMYACA0iPF2pZJp6nGjfD11xEwIX11rxbPEHDr9C+u/oVkxv/N0eL2rbM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=BC10UMqubIQOit+1bFsevLi8ivIKO24po4EZhLbTk6stoblRhobYUToO3izoqfjMxCkYUlwxpvjuc3rpXF87Ue1ql3XkQqjU5W6V0W4SHGU/1m5eRm9cG8K5wLR7G6nwfMKkB9vJQzBsA3PoVTyjt5n1vDfGhqxYdXJcUSKlSb4=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=XVuhXkstJqxv3h8XZdMY1Ie6b3rVvNkvqy35y5HKwc8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798679775736239.46522013200376;
	Wed, 30 Dec 2026 17:16:15 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	davem@davemloft.net,
	terrelln@fb.com,
	dsterba@suse.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	linux-crypto@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: zstd - Reuse the compression context for one-shot requests
Date: Wed, 30 Dec 2026 17:15:58 -0800
Message-ID: <20261231011558.29964-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217141046.3875611-1-usama.arif@linux.dev>
References: <20261217141046.3875611-1-usama.arif@linux.dev>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

This patch looks correct to me. Its output matched a fresh context on
x86_64 and arm64 with KASAN and lockdep. I also saw your speedup on
x86_64.

On Thu, Dec 17, 2026 at 06:10:46AM -0800, Usama Arif wrote:
> +	/* Reuse only a successful one-shot context under the stream lock. */
> +	if (ret || stream_initialized)
> +		ctx->cctx = NULL;

I have one suggestion for you to consider. The check above could keep
the context after a failed one-shot too. That saved CPU in my zswap test
when pages did not compress. How about this instead?

	/* Keep the context unless it was used for streaming. */
	if (stream_initialized)
		ctx->cctx = NULL;

Reviewed-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com>

Thanks
Laveesh
