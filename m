Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729055;
	b=3zn/7JWFET1JG73Y/CtyxH+/s8IydJrhJ7vZNEI2GhoXrO/6ADJXImXgXC3PZ74BuE/x
	 IylaZfUkEayBEwMebyN5SfoxTAQj9uYrjBHd06vH4mPCV/1WZBZ1opRNiq8mlDP1sUhqJ
	 oJutgYuKrNT2JVOG2YdV5ii9+ysHsbHQuuMtyI3Ofd4qvoh0NOTsUYcFKD9lKlvKnFDBv
	 k1bFxIz5NoMLsTebN7MN1okBG5aE2QTnYITMvUMpAU3U02e7nRjT6yTXOv+LeCDyyy3do
	 rswie4sGQiR/2N0mSLm3DZsEFapb5sFP0HKT9mJfbOd/U4RRILSQLp3fJiKVfqqwwiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1RClBAnAq4HEzHId8d59WKcXeYw6OVmq09OuhNi4UtY=;
	b=UFd9SiAohGaluhi/+QOthjhOPR6t+OadL8dwag1apDnGitM1k/lwh71dDPeY5diRrSlI
	 5wAZyCzMav3ujyrctSfeRJgw6JiP/HdqLatclwIARmpa9pTUy+JEQX8eb71TsPzvunzM6
	 diUzmlWK6Rdfhn1GnlIwJ1lyfehDCG4hlI5Fgyg1EF8lHG3wNEk1uWpLFCccf8HAb8GPL
	 imSpCL1rtyiertPjiGf0RaDw5JKEGAkWy8sAHXs7Ljkm8qUvOX5hdTXvoPrtLpWnJvyiP
	 8WnbyR7XVrnAOXlaFTkOjYeXvRHFdld/qNOHwFshWal0KCZccN0FlEMeTufPBnRNvxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxWYpPRn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A0FE7606A33C;
	Sun, 20 Dec 2026 01:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxWYpPRn
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A71B61F000E7;
	Sun, 20 Dec 2026 01:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729055;
	bh=1RClBAnAq4HEzHId8d59WKcXeYw6OVmq09OuhNi4UtY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FxWYpPRnXdP83PnSU0QbnEKPt6Re53stLW2U+n7OW+YorqYkPec/MDeiFljLIlQRc
	 RCrEkOz228W+l9gIfSc9Fuu6q3cFObo2TCkR0hENQoNO8OU40B5pz8E9xwPc2ZWFvS
	 hp2Th9r0OisRSGGrRPBMeyI5Z0jxhHIzBj1V47vYw+qJEjsNTwF+1Six7ZUE9crXlG
	 Wu+RJ2/Aw5LwQP6gUuESbWwFTcKqYgrG7cJcENNDGC1ddd8rzF1uiYMi9xJYC9/54F
	 nHyfa12fiM+EB7cp4pPmAYhB3lEeS+aQLewhdNCwpCfZh2fY602YqZmmBjyFiwxCgE
	 2pRGEYok8c0Gg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 02/25] tpm: vtpm_proxy: Honor O_NONBLOCK on reads
Date: Sun, 20 Dec 2026 03:10:13 +0200
Message-ID: <20261220011037.1461168-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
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

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

vtpm_proxy_fops_read() waits for a TPM command even when the emulator
sets O_NONBLOCK. If two readers wake up for the same command, the
second can return zero bytes because the first already cleared req_len.

Check req_len under buf_lock. If no command is available, return
-EAGAIN for O_NONBLOCK. Otherwise, wait and check req_len again after
acquiring buf_lock.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index d5f6fb50e2be..4b21106b2fd4 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -76,21 +76,29 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	size_t len;
 	int sig;
 
-	sig = wait_event_interruptible(proxy_dev->wq,
-		proxy_dev->req_len != 0 ||
-		!(proxy_dev->state & STATE_OPENED_FLAG));
-	if (sig)
-		return -EINTR;
+	for (;;) {
+		mutex_lock(&proxy_dev->buf_lock);
 
-	mutex_lock(&proxy_dev->buf_lock);
+		if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+			mutex_unlock(&proxy_dev->buf_lock);
+			return -EPIPE;
+		}
+
+		len = proxy_dev->req_len;
+		if (len)
+			break;
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
 		mutex_unlock(&proxy_dev->buf_lock);
-		return -EPIPE;
+		if (filp->f_flags & O_NONBLOCK)
+			return -EAGAIN;
+
+		sig = wait_event_interruptible(proxy_dev->wq,
+					       READ_ONCE(proxy_dev->req_len) != 0 ||
+					       !(READ_ONCE(proxy_dev->state) & STATE_OPENED_FLAG));
+		if (sig)
+			return -EINTR;
 	}
 
-	len = proxy_dev->req_len;
-
 	if (count < len || len > sizeof(proxy_dev->buffer)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		pr_debug("Invalid size in recv: count=%zd, req_len=%zd\n",
-- 
2.47.3

