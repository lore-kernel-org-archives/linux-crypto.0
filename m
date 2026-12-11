Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009362;
	b=47uJ9R/iFDLAGQ6GmPAgcHft+KQSjUs8+IbF+zvQjrRU89thYfOkbdiyNURNlS5HMUGS
	 w0B70q6esgpV3SX/9rn9e/q2vlaO9WveJz+m12dhdN6ekfl7OGEc1GVUrSvySo46DwH5b
	 GDFUCqMSo3Bcq0VebKhoRvtr6mzzKvT3PnH3K+P9NBcFnGRrxqekij8vAGa72f7KuTxm3
	 i1LmZeWSEE4/8FU9NTuS3QufHqudKCK5OVrwHhlqBAQhrpnM9P2mxhk4kOzs/+iieqSYD
	 HnwrnZ1erisfe5OLGSo+MQRY+is6i9WvsXE9Jek6Qvnu6Y4kKZWGaHPbxhS08xaeFuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HP4y/cb14K3PG8AFazovDgwrh5fWoK4CJtjGmpOEk5Y=;
	b=N9OYAGJ1Wn+HD/0H7SwLxFXMI3dih79M5fJLWy6vOpCOsgdngNdsjUDSgThMk2YgUQTQ
	 LAvtAYCUpO6hKdGdY84B3qk1Nq4wfetn55wRGTIdBtuHkvsGJf496g+7plYo340ZpJHUN
	 2lRa0QmVpiSbVeBK9NbH6c3dAMjq3KGS2KaDnOHe08TQYz2+PP+BaaJvrerrKZLtAqXhB
	 4z2cs8V7zhWiojAaiS9/97Tyt2KwUw5npR+bBf7uQZfFXEqnS+DpIojB6Pep8BlrYMFes
	 9za859JtDmtO7J8AYKVGyzWKzHuIswk3mBjMnK1lsYZSfNqQHhfoopHbp+vOo9003Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="He3Jyj2/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F606606A31A;
	Fri, 11 Dec 2026 17:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=He3Jyj2/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0889B1F01562;
	Fri, 11 Dec 2026 17:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009361;
	bh=HP4y/cb14K3PG8AFazovDgwrh5fWoK4CJtjGmpOEk5Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=He3Jyj2/aYpM9plRJKemcCf0j2SyADFvlTzTQWPvnfGpuAYDyc75NpYKVmOzDnpSr
	 RVGKWZHBhcoeLGjJ07dqBPRD5NDmy7xnIfuNudRYqCQG4PG7EZ8QWpo860VIi1mYwA
	 sW1O0f53Pghx2tXf9g2EJnburC/rc+mxz5p3rc+fOlGvmkDl/L+n6NHbbjH9INGWlH
	 SntuotpZszoiv/7qFC+GUQk0V4hdCYLD1IaNWA/AHqhaMV5D4FM17cnfP5f0Cd+xlG
	 JxsXi4qihTKr4OdPdr9K492Eb3/QLcbgGHVMQFn2GjTyNdXQAZxNjhrN1Zwa8H0xzB
	 Dg9qPnY19wszg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Haren Myneni <haren@us.ibm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Bulent Abali <abali@us.ibm.com>,
	Robert Jennings <rcj@linux.vnet.ibm.com>,
	Seth Jennings <sjenning@linux.vnet.ibm.com>,
	Dan Streetman <ddstreet@ieee.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/12] crypto: nx - Account for hdrsize when sizing compress() bounce output
Date: Fri, 11 Dec 2026 17:14:11 +0000
Message-ID: <20261211171522.144882-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211171522.144882-1-lee@kernel.org>
References: <20261211171522.144882-1-lee@kernel.org>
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

When compress() falls back to the bounce buffer at nospc:, it sets dlen
to min(p->oremain, BOUNCE_BUFFER_SIZE) without subtracting hdrsize.
After compression succeeds, dskip is incremented by hdrsize and dlen
bytes are copied to p->out + dskip, overflowing p->out by up to hdrsize
bytes.

Subtract hdrsize from p->oremain when computing dlen in the bounce
buffer path (p->oremain >= hdrsize + c->minimum is already verified
earlier in compress()).

Fixes: ed70b479c2c0 ("crypto: nx - add hardware 842 crypto comp alg")
Closes: https://sashiko.dev/#/bug/linux-f0b43673-8815-4f13-a7d9-658940af36b2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/nx/nx-842.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/nx/nx-842.c b/drivers/crypto/nx/nx-842.c
index 4f96c2b2397b..a5c3f1d61d0f 100644
--- a/drivers/crypto/nx/nx-842.c
+++ b/drivers/crypto/nx/nx-842.c
@@ -207,7 +207,7 @@ static int compress(struct nx842_crypto_ctx *ctx,
 	if (dlen < c->minimum) {
 nospc:
 		dst = ctx->dbounce;
-		dlen = min(p->oremain, BOUNCE_BUFFER_SIZE);
+		dlen = min(p->oremain - hdrsize, BOUNCE_BUFFER_SIZE);
 		dlen = round_down(dlen, c->multiple);
 		dskip = 0;
 		pr_debug("using comp dbounce buffer, len %x\n", dlen);
-- 
2.56.1.987.g2ec0ab4260-goog

