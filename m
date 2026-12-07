Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670848;
	b=swH3Ym+nvhKUDB05Z+ddnbsYy0YZYsPj37xXcA6dqUQdrDzalbj/p32Uj6bemhgy6WQK
	 EIcv9T4eujIjm4AbFSLxO0mcdoEVZChBk8OZ5p935dwJ8n+rHg1ZTpV5IkryH4Ft2ymsO
	 72zIZBEsVUJsXYyWFjlnCldMc32kwVAFBeIg9rWKVhv0M8APz6d/bf3Uy/MapPqeETb47
	 af2rGAZLhcJ6oTXdieS/mG4xMHtPUnM7BznsHlPi2iTtcZjdj7h+4c2f7/wt0tqtvJyBH
	 3/qWuo2Z3Dctpsz2v65IP6jsJuRTRxLa0xc6TpAwhUG5zUmcpDnOl4KzNtsZkybMafg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670848;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tKpFgQNGDSC9pBSmZScI3Dg27fbtIVljm/g8bAitNX8=;
	b=DWMxXnblv/DcyKSieHsaae1dscfMkKV03/HNIrjTKj1FI073766UNzaBI1PqNI38PRJI
	 sHVJPZIPj9fgnoeocnbAkHKHnqnd7FHdp1+x3eaxjXKN9e1xH4ff3e+rCLBrgfQx5WfSh
	 66ITKAE+vbcwIoB2DUtjJhMw2Tb6F9HxwnBSGowYeplurwRCUc/B3cA7jEHctcJKvFR4M
	 26NTutuKEOkILtblyRa52DT6VBi5HhoXeM/iYgOTDn14tCPj2g5Tcj9uCbxMKsRDHXkb3
	 xCvTP4c8GuAGM6+AAMHVARfVYIw0ytefsDuh+gmGBiQWELIGM6D066wsALVZe+6wCmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMMcX3bl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B233606A680;
	Mon,  7 Dec 2026 19:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMMcX3bl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F2371F00A17;
	Mon,  7 Dec 2026 19:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670848;
	bh=tKpFgQNGDSC9pBSmZScI3Dg27fbtIVljm/g8bAitNX8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OMMcX3blqtBhbZAguZBmGpvV386PcKeC4+w2ef69SvSUEfR1lbcMCYRRHl1uEvtOt
	 iKlxhCDBcEHuaIPsabaWAtpvadCT3p1iwEOkXJh5GNpRMo7fyUJ26mP7/AyYJLPHSy
	 7qpH0RkndD+oeZ9r029mvp6DSgxG6dfX8shXgUecZKtgnU33KNSTLX1hXOwK0ebZEs
	 5YX9dMSYDeL52LGctzSp0WG+HVzI66u5Doh/DkTv7Wf08hVHbijZehUpXuLja+N1z7
	 3J3I0v7RMBPCp4ydRjenU1mCZ9TMiL6VBOM3kFvrzGzHqh/X9pCu2R3OoLjs+mbhmu
	 Le7t6235xzluA==
Date: Mon, 7 Dec 2026 19:14:06 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the
 zswap_entry.
Message-ID: <axcFdAoJv_A1dsdj@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com>
 <axb6gMP7W6ZCgrXS@google.com>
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
In-Reply-To: <axb6gMP7W6ZCgrXS@google.com>

On Mon, Dec 07, 2026 at 06:29:15PM +0000, Yosry Ahmed wrote:
> On Mon, Nov 30, 2026 at 09:37:07PM -0800, Kanchana P. Sridhar wrote:
> 
> Please drop the '.' at the end of the subject.

This applies to other patches as well.
