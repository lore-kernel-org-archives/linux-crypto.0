Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799214;
	b=K4O9YpSIOiTZTWYMzkIcoXnFFftKLf9DpTGG47Z3BDN8HaPbP6pLYlRIiuhGOp11UW4u
	 UjHD8F+BlJlWJWTKm/PtrXfLet4NYhHFRy4beZF7QteAFW1NEPNz/4HkjRVWkMLYF8q+H
	 gp9snR+k/ZIYOjqqc+7ICRLayng0BgZTuIL0D2boz2G5n/SX6mTWOgqCtCNord620ABA3
	 uHQ2oVBSld9YJn53GR/swxptOL6MincPIH2SnnxhfFCA8zsnhSc+4J07MCTXBksrqCsoU
	 Zu9ljtPLajbWNHzpoxzKAf00NVyis3QtB2ZjGzWxKg2PTOLKXLFOhHHPKQYmeJjxRqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lrDnlS8nMBmfE0Q1kZ71EcRH0+ibUkZEc1hzfMWiLnI=;
	b=ABPiRjt5Cs+tErcEFTE6sD6vtsbauIDHAxY+DV07FsZrdw3sHpuzaS+SC3M8NGWrEWiH
	 //w0hJUJ1H1vPTsK3CkhgA/B3ckv/dH0IenGt51Id2Dx3v0H6kBZQZqdZXHiMCjW8/yiu
	 mFe9qtQdX95W0PyeudtjZsR5+x4xRmJ8yWZyvGqWdbXLyjjJNNPuWN16z8IdQ3EkgX0J1
	 BOpp3cvkcT2OH4XfOWo/sdq+CXq4kWIYZvZ34hvPmea2C6Qrw1O1I4ylT+gSuiFV4hXDD
	 AT0VnxXD+7gJa/k/FpN8k7t/XzAv8nn/ZIFNl4Rz7EiOFr87u3MKU5epsHRIC8XFlWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1DLcU2H;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9CD606A32D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 06:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E9CD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1DLcU2H
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-170135e43c7so919485c88.0
        for <linux-crypto@vger.kernel.org>; Tue, 08 Dec 2026 22:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799212; x=1797404012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lrDnlS8nMBmfE0Q1kZ71EcRH0+ibUkZEc1hzfMWiLnI=;
        b=M1DLcU2HsFOtbS9SzfacpqulfUVaJutRcN4ZTTcoyppsojd9WOj1J9shzOYarq0FBm
         26awp4u58WxNqcF+PTdZJfkIVEFuxpjc8jvk3jl/IZNvjevoWLRIkUsiAl+ZuA+Wdsw2
         2BXX+1lQEksyDSmVpA4yWsuHDPjLtiUOLN9zRb8aHQDElDJI+JwUiTbBW72687CTARpK
         nQLhBJ8mVbu/5cznaXQ9joXpezITH0aXswpmyvy8AqsLNHl6Zs6NYlOTm5Q50q0PDpAt
         B4XUvazvjr8VQln91Xdb1uS2xALAtLhI/SeRIUhj6+5lj09/3GJEQ7IbrUHC+ZtHMigV
         U3JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799212; x=1797404012;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lrDnlS8nMBmfE0Q1kZ71EcRH0+ibUkZEc1hzfMWiLnI=;
        b=jTQfqJ8PzsyHN375wwXgvHq2koZzUazkQbnn4HaGafswrBrPzaPyQZZcQyLRotKLk4
         aIE5OYD73ibyG8SShZxz5eTL5Oa8i/lm4q55U/019Yapb8+ddPmTFkGBfdd+D+wlCGIv
         +hh5Tn0AeBVY0Wv/xb2m1jauuuYj5N+ObZ6Rga9JCrMuTdwueSnmaCk9eNNc9A3QPMD3
         RMBy73IJZiq+WYhtZ0w0iS1ckCX+pYdKYugXfh6NygMFHSJ209yNEHBvPYiiGsupAIbR
         mrRIouf6O8FbPRWzrgHac3kT8h5t6opq8NfKXQSpTU0qHe+poacl4A9BFtsi3A2DPI19
         XTrw==
X-Forwarded-Encrypted: i=1; AL+hErHd9ax7iWQ97rAWGnC0Lmi01P4DrO5S3ATiy1tMfst1zAM23yDk45XeT6LFe6hyNMdpTiNI7+n3iO1iVnM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rPVtWVGX5UsFo3BkilEqPvGTUB5p7JMvceHLkUME15VMd+B+7
	j89D+iRsn5EerYhF1flmDKz7C8xJfzEsvDPkvggpUzXp2M23v9mLZmRU
X-Gm-Gg: AZFdTZdfRZtTthpmRIMniv0MkZWnqe3KohlIk6ZEazRruMddHp2uHsde98LDVzYkvxB
	JOfT5Rv33ScjIURTks55hUTyQJoXGMrVzutPLN4ONLvmkY8HVrZ2dedcaHa08jbCKOPciS3lm8F
	5UgQPWJIqpCgHAj7peoIoaGO0gM8q0sc+ZBVaa785poLLPdOBtzCPoE1QwxFl/E9dVqXLXiGvgP
	dK3A3NnO5QLPSKAWI9hQAFFdZwZiuR39H3ThVDKYG6cToo0Gm0rSlT7MLWrKLr105Zl+UWejCLc
	WleRsyWn6pmBRdxHpel3ecR7l9uNYflwzWlVZbbckz8J3SMucv7rsr/Ba8hLSt7O6LIekPqtnmz
	ug3G5S/RGaruyodo6XLElAGU0PxbOaceRzWFRzabIDjjfGgJYnfXOx8Qu8QOb2LYfA8k/480lrO
	Pk8ms3UEQYBXdX41UcloR4FNsey6NuQvsPh/OcDJLMnEIt09zZRwGRYoon+ciKKrlaXZn8KkhNW
	nS3w40SRhG7gsZX/1W9isblQZNEZNT+6pLMpdyjPZmnSWySfRgXQoOTsPsofRZ2HHY4tlkkjiub
	Sg5RRei0uUHp/590gDkp8PO076dCGcMg/nLeF/z9CQ==
X-Received: by 2002:a05:701b:4508:10b0:1a7:216d:157c with SMTP id a92af1059eb24-1b5fe887033mr1346732c88.34.1796799212243;
        Tue, 08 Dec 2026 22:53:32 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ad149sm4681211c88.14.2026.12.08.22.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:53:31 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	John Allen <john.allen@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	David Rientjes <rientjes@google.com>,
	Peter Gonda <pgonda@google.com>,
	Jacky Li <jackyli@google.com>,
	Atish Patra <atishp@meta.com>,
	linux-kernel@vger.kernel.org,
	Tom Lendacky <tom.lendacky@amd.com>
Subject: [PATCH v3] crypto: ccp - Do not hand a short INIT_EX file to the firmware
Date: Wed,  9 Dec 2026 12:23:17 +0530
Message-ID: <20261209065317.151360-1-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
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

sev_read_init_ex_file() reads the INIT_EX non-volatile data from
init_ex_path into sev_init_ex_buffer. When the read returns anything
other than NV_LENGTH it logs the fact and returns 0, and whatever was
read is passed to the firmware by INIT_EX.

That is deliberate since commit d8da2da21fdb ("crypto: ccp - Initialize
PSP when reading psp data file failed"): the firmware is expected to
reject invalid contents with SEV_RET_SECURE_DATA_INVALID, and
__sev_platform_init_locked() then retries the init, which resets the
non-volatile state.

A short read is already known to be invalid, so do not depend on the
firmware noticing. Zero the buffer instead, which is what INIT_EX is
given when the file does not exist. That takes the same reset-and-retry
path, so nothing changes for a file the firmware would have rejected.

This is hardening rather than a fix for an observed failure. It came out
of looking at the INIT_EX failure reported by Sean Christopherson [1],
which it does not address: an interrupted write leaves a full-length
file, and a length check cannot tell that from a valid one.

Link: https://lore.kernel.org/all/abSWm4wyY91I4zf8@google.com/ [1]
Tested-by: Tom Lendacky <tom.lendacky@amd.com>
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
Changes in v3, all from Jacky Li's review of v2:
- No Fixes: tag. Passing the contents through is what d8da2da21fdb
  intended, with the firmware's integrity check and the retry in
  __sev_platform_init_locked() resetting invalid state. The changelog
  now describes that instead of calling the behavior wrong.
- Link: instead of Closes:, and no Reported-by:, since this does not fix
  Sean's report.
- The code is unchanged from v2, so Tom's Tested-by is kept.

Changes in v2:
- Fixes: named d8da2da21fdb instead of 3d725965f836 (sashiko-bot).
- Shortened the comment as Tom suggested.

v2: https://lore.kernel.org/all/20261201052947.2306233-1-gokul02k@gmail.com/
v1: https://lore.kernel.org/all/20261126092001.2099312-1-gokul02k@gmail.com/

Since this changes no outcome for a file the firmware rejects, I am fine
with it being dropped if it is not wanted as hardening.

Tom Lendacky tested v1.  I built this at W=1 with
CONFIG_CRYPTO_DEV_SP_PSP=y, and confirmed sev-dev.o is not built with
it =n.

Not covered: the write side.  sev_write_init_ex_file() opens the file
without O_TRUNC, so an interrupted write leaves a full-length file with
a new head and a stale tail, which passes this length check.

 drivers/crypto/ccp/sev-dev.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index f833cb7e4da3..e3554449c477 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -302,14 +302,22 @@ static int sev_read_init_ex_file(void)
 	}
 
 	nread = kernel_read(fp, sev_init_ex_buffer, NV_LENGTH, NULL);
+	filp_close(fp, NULL);
+
 	if (nread != NV_LENGTH) {
 		dev_info(sev->dev,
 			"SEV: could not read %u bytes to non volatile memory area, ret %ld\n",
 			NV_LENGTH, nread);
+		/*
+		 * A full file wasn't read, resulting in a buffer containing
+		 * invalid state, so let INIT_EX start with a zeroed buffer,
+		 * similar to when the file doesn't exist.
+		 */
+		memset(sev_init_ex_buffer, 0, NV_LENGTH);
+		return 0;
 	}
 
 	dev_dbg(sev->dev, "SEV: read %ld bytes from NV file\n", nread);
-	filp_close(fp, NULL);
 
 	return 0;
 }
-- 
2.54.0


