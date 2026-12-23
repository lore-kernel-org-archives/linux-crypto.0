Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990195;
	b=na++H/m62OqV3O0jDHfPQihrQpVEKnnBeEMcquvMJ3ZiEYC0i3JkZc8PdsZud/0Ce0RT
	 qL0LcLM64elzLtuJ58BD2C6L6kCxo30UMxUQR/Gpx35/4N4O1J7ggP1GTHhIthocDW9uW
	 u6PN4iQP+528tAANUOOVW4WZNP+/+hMhXOI7cjOEOH/OXUb7ZLGH0bboIQ133mBjGSUOC
	 D9qAUKuFLovLHp0e3EAdKGTp/a8b/ysTcAhyC+LFgBgsyrnMvGmyPRcQorTEJ+IuFB5AC
	 0kpWOG82ZV/JylBPECmOFkAb594PGkkhZ+qvwbH0Ypjw97dNmKJsHkI3W8PuNui+tbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gXUUIDX9ZyrIdVUFZXM3qA/PJdJpv3jiKYqbFU0FnZQ=;
	b=T3B7f1SWnxm1cMuoiv41vmBtqlbvqMJ158qJkEgFwLoLyiB3jRtEroDJV2WKzEmKPE8r
	 mCCWr0cy3SfZnJAP8ZXkOtGx7XsKOJPuN9sVuXMYyW9YM/RGvaYqB8bXN+GH/CEGH/y+/
	 09TqiEe6w3nODvDm4hBICJqGfhlhijdYPewqMzWHa1tL0tt6CKA9gV/UZU2QasNqRiE51
	 J3x5FrjMtKw6FhW8i2xCnkLUXQvz9Jb+xrVq/LgYz77uavZV86PwXRgLwuXNtF76K0Y2f
	 wmS6sN6eZPQ5ucVP+wzEg8HmQz99jnlM9UZqAyIgTbhBn67NQjM82V1qWrRL656FtUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A87CZBJN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7494606A31A;
	Wed, 23 Dec 2026 01:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A87CZBJN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFBCF1F000D9;
	Wed, 23 Dec 2026 01:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990195;
	bh=gXUUIDX9ZyrIdVUFZXM3qA/PJdJpv3jiKYqbFU0FnZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A87CZBJNzfcMo9GhDKBXANcKuQaufBi2wU+4Wos8RsoBqE3grKvPBrAi+3k+d9kf6
	 TUoguaboBS/7Ymm4RRnvBvCpqt/8PD5zGU94EIDT7D3H5kxq4hasEvvm/VnOORSKob
	 hhH8o7iyY/epI67kL7PNx+pOlPTlnzpztY3j+C2UbywAmROQYjbEz46SyvFuvZijav
	 wHVAIDqCr1bLY7Y3M2Ci3qdJuf9z+F+N4XyFwvTi1nsdGIsIlp2QfW3isjJp+oczjj
	 lJZ1I8Y0TkNONEdwxt9t6mAMYreS2vGlYT73WcuBkU//KdVzaxowYX8VLfBWuPxITL
	 4FzLBabEBBzcw==
From: SJ Park <sj@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Yosry Ahmed <yosry@kernel.org>,
	hannes@cmpxchg.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
Date: Tue, 22 Dec 2026 17:43:05 -0800
Message-ID: <20261223014307.95163-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CACpmpod2KGWfbiVc0vSWunuE4yzVpwMxn0F62MzaQ3hheYHUuQ@mail.gmail.com>
References: 
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026 13:58:10 -0800 "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com> wrote:

> On Tue, Dec 22, 2026 at 1:37 PM Yosry Ahmed <yosry@kernel.org> wrote:
[...]
> > I won't discuss this any further. Drop patches 5-8 if you want to make
> > progress here.
[...]
> I would like to get inputs from the other zswap/MM maintainers (Nhat,
> Johannes, Andrew).

Just my two cents.  I'd suggest following Yosry's suggestion: focus on merging
the first four patches for now.  You both agree those four patches are
improving zswap and acceptable.  So I find no reason to  block the first four
patches for the remaining patches.

You could discuss about the remaining patches after that if you still want to.

I hope both of you to have nice holidays.


Thanks,
SJ

[...]
