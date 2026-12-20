Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729052;
	b=oAsdADd8oQrK+DK78aqWu/ed5in4F1rq0d66eE+eF9L8mI4V2YYGWvK5b/1FUXMdKEPD
	 IqlU60gRQw69XCVKQgUJvP3KBz/yp9FCu5dLCYnjU31/0zk7wjySBl28adoHX47JJwWUS
	 MyyyITJkWUab6vWWLgG+fzgvo7W2YTPBZlsNzairR9iHL7by675EEFMJNTq/ZYa1RkQQr
	 AmHgnjBMPsspG4FHnnSRPYcpGtrV6l8iN/Ejia+evOpo/ory8+/Gw02XWRgMuipF1MXQR
	 f2GtcqBcE+tI8ryFUbZ1H5owQ86Ii/k0wuszLJWP1R9E8k+KVA9nYrqnQK8vya+J5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729052;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kKVe1c+gtBsJ582AeHo5KgIl5lR94wR6u9LTRxrXLkw=;
	b=TTk271KzGZHjY4dcULtGcCQPpFzIK+xPNBL6p6Geo+8HE+NoX6Laf+xtuy9V+zGnJEKI
	 FnfzMjsXxAxFiBHWtDn7M3ZjseDIfagnDwzYDk8iRa7adh2NkoOZK2ME7F60YM2ubV2Qp
	 ulk9tPzG2bdkmpzFXQHPcFyNyOJ9zw72dV6XuRxYVfUv/CjP7aoGP0bdY8fiFRgIKABvX
	 fomcqDtroUtF+PVQTttsanm88rJnLLprbbuj88cvi3kv5OroW5+X7hp+/aOZPkBiyogMN
	 PxB1nflbWGCW3Mk+sdO/N+hL9p9FdslHkK+G14QBLY3BK/j6ZJf5LSCT9rQrvllbz/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vp5FxisK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E189C606A334;
	Sun, 20 Dec 2026 01:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vp5FxisK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E51231F000D9;
	Sun, 20 Dec 2026 01:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729051;
	bh=kKVe1c+gtBsJ582AeHo5KgIl5lR94wR6u9LTRxrXLkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vp5FxisKl4DVzOe1jmOj8u+cKX96P6HeN/TN11XInZzMnyTW3009/EJpgeS5ObOT2
	 X5Rssg8iD68uTHN9JozSqeDGvXFFwmVvWbU6aoCmIh6hWLDBJ1X9+zJnQQbHIAy934
	 YaOmFpuEuyWjkh9LxGcMlrxRl2OtOz7MFjKSFD45fikaN6v7UmD2gqUk2a8Nk3zfhh
	 ysCuvE2uNcRdOSi/UsmNEs/w9olDs8WkLeG3KKBLC2VBe0XTEnBDdbDU9p/NkbLDRN
	 8bbjainQR1iXyVMphl7nC+qSHevrO3memzEKLh2bbN9rEdMZGOFirMDLJpqvvJQka8
	 7/Tz2EJR9DseQ==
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
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: [PATCH 01/25] tpm: vtpm_proxy: Allow the emulator to retry reads and writes
Date: Sun, 20 Dec 2026 03:10:12 +0200
Message-ID: <20261220011037.1461168-2-jarkko@kernel.org>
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

