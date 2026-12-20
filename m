Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734287;
	b=JxVZ1ygCJXrYTEcnsKwfD9WjNZVtQBGMVk6C9y9YOxqAtDjtK6YdK3a757GvT827mnt1
	 V5NV8JvpgNooJLk6PIS4zP5nnf3yFrl122JIVF8y+oAO7dodPUQ4JPM45NyoAo6Seop9J
	 zFnpRjpK1zE7WJJzlcQuuMwuqen2L7yQiRLEPTyKr2efMPHMc+xcmAyk9puM6p/jD+dDx
	 l7FoI0thvOst6RoloJRqe2Wjk7Rz8zL0HyX2dAdOnieyTTV3KbV3Jq+3XcC28/BXvvbVW
	 mjsgfhjy5boY69pNM56QKXoGCGhAUO4TkLGvf4vEdPKflfLybsm6u7AKWMSo3TK32Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kKVe1c+gtBsJ582AeHo5KgIl5lR94wR6u9LTRxrXLkw=;
	b=SQhWKB0Ov9e3SVRfc11wAkWE/CTBhGp9GdW0j071Dx/giot4p5exNWcqUSG1kmAGzruC
	 R9L7ea8T182E+RJE349EvQjAmNBsQCkUmNhQgcUxLZfWzCjYWwm83S2MRMA+tb/xWwOm0
	 nFp8wGr3oS8s4bc2wcozAR81F3JBzwBUUGEq2DTBtcGy2ioajS+m1RoN8lyNOMKeIDYk3
	 IPSiCezv3taAVDSVPsvV+7URRmlxeh5R2AHp9EOaPyN5prKfIdtRTUEI9W2hKAy+eTFo5
	 7W2YNwZiTcdSiAN3oblnSVQILn/R2G9VxB0wFIIecPeXF2xoeqe9hqWmnQc6AtM/GFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbKTNYmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9B1D7606A337;
	Sun, 20 Dec 2026 02:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbKTNYmR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B2F001F000DB;
	Sun, 20 Dec 2026 02:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734287;
	bh=kKVe1c+gtBsJ582AeHo5KgIl5lR94wR6u9LTRxrXLkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RbKTNYmRidLOG/QZSVgohq33jPo+Uc721x5DeXjnAc1/waV9rAaqFRqFzoVdTqApq
	 hp/liRbNaGcqh3uUUmL+GqbtSK/0rUlVLivT4ixkCHtVrNByFKm3QyhRbfBYfuEuL+
	 1W9tsGmK670fh8gxVrALa7z6KYbytPxt/iC5mh6Yg0beUODS9/OGT4chg44b3528+x
	 DRb8m7ZVXafuGirWUpgcwxJvwfpiSo2x5kK0s85Mq89SB7eno14Mw4LvoMCFJVqSNb
	 oUIjl5kzpMeBMkZ4fFQFRXlgfVSx9oRLjGYffJPjGjxX+LPgriYd0o5OqK40AJloMl
	 tUn6Y4YNychdg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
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
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: [PATCH v2 01/25] tpm: vtpm_proxy: Allow the emulator to retry reads and writes
Date: Sun, 20 Dec 2026 04:37:24 +0200
Message-ID: <20261220023749.2382873-2-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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

vtpm_proxy_fops_read() erases the TPM command even if copy_to_user()
fails. vtpm_proxy_fops_write() clears STATE_WAIT_RESPONSE_FLAG before
copy_from_user(), so a second write fails with -EIO.

Erase the command only after copying it to the emulator. Clear
STATE_WAIT_RESPONSE_FLAG only after copying the response from it.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index b81fd2a537df..d5f6fb50e2be 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -74,7 +74,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 {
 	struct proxy_dev *proxy_dev = filp->private_data;
 	size_t len;
-	int sig, rc;
+	int sig;
 
 	sig = wait_event_interruptible(proxy_dev->wq,
 		proxy_dev->req_len != 0 ||
@@ -98,18 +98,17 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 		return -EIO;
 	}
 
-	rc = copy_to_user(buf, proxy_dev->buffer, len);
+	if (copy_to_user(buf, proxy_dev->buffer, len)) {
+		mutex_unlock(&proxy_dev->buf_lock);
+		return -EFAULT;
+	}
+
 	memset(proxy_dev->buffer, 0, len);
 	proxy_dev->req_len = 0;
-
-	if (!rc)
-		proxy_dev->state |= STATE_WAIT_RESPONSE_FLAG;
+	proxy_dev->state |= STATE_WAIT_RESPONSE_FLAG;
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
-	if (rc)
-		return -EFAULT;
-
 	return len;
 }
 
@@ -142,15 +141,13 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 		return -EIO;
 	}
 
-	proxy_dev->state &= ~STATE_WAIT_RESPONSE_FLAG;
-
-	proxy_dev->req_len = 0;
-
 	if (copy_from_user(proxy_dev->buffer, buf, count)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EFAULT;
 	}
 
+	proxy_dev->state &= ~STATE_WAIT_RESPONSE_FLAG;
+	proxy_dev->req_len = 0;
 	proxy_dev->resp_len = count;
 
 	mutex_unlock(&proxy_dev->buf_lock);
-- 
2.47.3

