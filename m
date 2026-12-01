Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103008;
	b=VaG9F1eF7n3qDQhyXJhVFozdoNGoImHsjULd/VyiXar9wMhXDo04U1iPZPq4SgLljjsR
	 4Uzob34+kNI3IdxzegPOaeFzXPdqALW0IeUz5lZQJgxCHBFP77o2U55FGwhwKolSghSG0
	 4TWJ/7JsVpOdxzgw+y1jB7oqeOnhAWMai34WlBOeVulPZ6rrKMr8Hpe3l3cQ5BqbQ4T3k
	 EezsLqsZ6L3rZtOkeQuNh7jxWiCxYC6q4R97ToVi12zqo5R3bu7wRkQ5UdWqvkD43Fz/A
	 zDtgbinH3rWy6UeS5DSr3nAXj1kfMX1tPZnvyYk/OMdh5g/DVlAtHp8oTDovVVEZflg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TTGfsqH1JcjlbPK4svPq/LveUAZmomuOSbVslUPFfGQ=;
	b=dCbj5VQ4DzKQuhzLhpwTFMGRuERoTSAc5U/PL2KwSAGKLtnXaFAv7pyuR567Cg9E+hkn
	 el9IcpzMtptydjFgivHKArat6G6QQdiS7MJWh2iSH+iGECPE+ar/+2sPcXgw6zjsmA0xp
	 PANCAUKKw1Fmr4dL60CgAGz0k/saezgQOPlcGRVwdvXKT+w0zqIuyqj+1gHbdxRJM5C8Z
	 /IAIx1xNmAZXlPF9tmhYGBdZwYrtmaFcM5CEyP9lwR7S0CalSNYHjwno9CSYNin+tnten
	 4uz/jz4Mwr1vVpndjkYyr7cRcGJBAJdrOQZNzN48Ol6mvSXMka5U/hmAt9vJ4RCBi8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ca8f+2U;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CF9606A32A
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 05:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CF9606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ca8f+2U
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c71feeeaso8591902eec.0
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 21:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103007; x=1796707807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TTGfsqH1JcjlbPK4svPq/LveUAZmomuOSbVslUPFfGQ=;
        b=0Ca8f+2UKtYVs6aA/ISa4q/oOxD2BQicIMhHusxGc8KIdHDD6sZQJkFs4uU/86+U72
         tbVzN2VEaeCBhhNyngoq2XJXjCyFUQxrvqpEksFLYvimSHD2NWebiXoP9X65V2jmhJ/5
         Tld6q07Pey8AqahiMPSZjT7WpzaJgiky1Q/I8JchqENubd28Ilg/SIaR3ZaLMx12ciGJ
         1Hu6lPiZH6YfFQeJru883WxvIokl0B+O+a2icCva98RxRXOgBIiEPxIyMTCBeWpY5ylb
         s2EB25FyiDCh58RiwL70rRJTQ2umfVp4UvaTYJ/DPx95XQv5v0a8s48xwO+OpOl24J+n
         d9nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103007; x=1796707807;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TTGfsqH1JcjlbPK4svPq/LveUAZmomuOSbVslUPFfGQ=;
        b=fARs0nQbLoe/MEiJ2xlx0C2wvu/3v7to3KFUlb1/tggM3B+SQpMlXloD1ChSHDu9OA
         b28WEpT4Cnwt6Ex3zzjTDDwqn9ycPw4Uoj9eARJ+nElQ8VdLCbKG3UJQRZd8yuKL6UCF
         CIZe//CminboSLHwDEur4/yG88leTTVEUA+gQm45mf1PjecQu1lkNCc8hPrYA/LT+DS8
         e5zEYy8RiHC2IjhtjDgRCxpQ9QFOknhaVpuUistWV2A8XO+U//WsBKHpK86vdW6ym7EL
         xQZsXwdamfh6tOmGcNsKBjFLDE1T0jygG5yX1sW6B6jL3NRt6Lx/wjIs9PCMhlkLQSC4
         dveA==
X-Forwarded-Encrypted: i=1; AL+hErHm/5yIkw86KoExiqo17flPi3Q4GD9/LGzVgsSTYAvHkpktjaOplUkQ4VUPsgARIb/tQLb9j0SdNDXzYDY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+i+bD+708m4AK6pckGdAeL/DnCxwOp5V0n9iCR1o9nx4EmyTWH
	1ulob8Zz36al9EMMj+2L765RSyvzk+tVNFYxYGl2yoYiCOvYNbbZ3UYR
X-Gm-Gg: AZFdTZfwzFuOq5KsuDNthDpVDfmYZcIBED8XankTO3jlR2Y/JiVczCHik1qab6Lo7bH
	VglWhnih5gNhkdy/gtcWow5yaCNPSpv3bGmi5v3kJtNE4HBtlAqTCcNLqIYeD51hyoLAcbbJJvC
	K3w0BnauKKh7US/5VYkE1CN8y+eGDurp7IXQJmrCOKnD8HmkTME5XPY3TdeT8uZCeHrldezAALz
	SXq2maopibHuvPVohXyBrky59aykQFFPvlNeq/xSw8E0hZJ3PoYOy7k5rOhZI70NSB1C0r8DTrk
	11GnCaMxEFaC0Jcvcboc9l2O8RXCUXPBqSPGzqck7yst4zGWHj77YtKhoHNp6c7gUNl8vIZtgZF
	TrJbuoSbprrTyupUesFiyCRguIFW7Tjh1ZNLpgvAW2ilcxGd9VNhPil/lE+aJbRzC6ULW8qd4ll
	1Swl0gFDY0Hz2eXJd56isPmvS5qrv2iIcnxrQsEAR2E1KkEHLeR8JI3HqG7MiLeLBpHLus9b4Bb
	n2Iy+FwuhFWVNvKay9/hDM018HBKJ6aL+5yOu8AxHwsNhWbe6ZeaVIpNj07MNu1sZOjx0lgJYmx
	2FlmgZeIncnRHNR6I1PGtqWkxNO7hKOwFDQsYPPnWUEWDdXw++nxkTcWLOlUdsk=
X-Received: by 2002:a05:7300:1486:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38570e24c35mr48239067eec.25.1796103006978;
        Mon, 30 Nov 2026 21:30:06 -0800 (PST)
Received: from 10-86-27-207.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm103101247eec.15.2026.11.30.21.30.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:30:06 -0800 (PST)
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
Subject: [PATCH v2] crypto: ccp - Do not hand a short INIT_EX file to the firmware
Date: Tue,  1 Dec 2026 10:59:47 +0530
Message-ID: <20261201052947.2306233-1-gokul02k@gmail.com>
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

sev_read_init_ex_file() reads the INIT_EX non-volatile state from
init_ex_path into sev_init_ex_buffer. When the read returns anything other
than NV_LENGTH it logs the fact and then returns 0, so the caller carries
on and __sev_init_ex_locked() passes the buffer to the PSP as the
platform's saved state.

For a truncated file that buffer holds a prefix of the old contents
followed by the zeroes the page was allocated with, which is not a state
the firmware ever wrote. A negative return from kernel_read() is treated
the same way, and then the buffer holds nothing but zeroes while the code
still reports success.

This dates from commit d8da2da21fdb ("crypto: ccp - Initialize PSP when
reading psp data file failed"), which stopped a failed read from failing
the init, so that the PSP is still initialized, but left whatever had
been read in the buffer. Before it, a short read returned -EIO.

This is not what the interface promises. Documentation/virt/kvm/x86/
amd-memory-encryption.rst says of init_ex_path:

  If the file specified by ``init_ex_path`` does not exist or is invalid,
  the OS will create or override the file with PSP non-volatile storage.

A file that cannot be read in full is invalid, so discard what was read
and let INIT_EX run from a zeroed buffer, exactly as it does when the file
does not exist yet. The firmware then repopulates the buffer and
sev_write_init_ex_file_if_required() writes it back, which is the
"override" half of the documented behavior.

Doing this for a negative kernel_read() return means a transient read
error costs the platform its persisted state rather than failing the
init. That is the deliberate trade: the documented contract allows the
file to be overridden, and feeding the firmware a buffer it did not write
is worse than starting over.

This was found while looking at the INIT_EX failure reported by Sean
Christopherson, where an interrupted writeback leaves the platform
unusable. It addresses only the case of a file that is short or unreadable
on the next init. An interrupted write leaves a full-length file holding a
mix of old and new bytes, which a length check cannot detect, so the
reported failure is not fully fixed by this patch.

Fixes: d8da2da21fdb ("crypto: ccp - Initialize PSP when reading psp data file failed")
Reported-by: Sean Christopherson <seanjc@google.com>
Closes: https://lore.kernel.org/all/abSWm4wyY91I4zf8@google.com/
Tested-by: Tom Lendacky <tom.lendacky@amd.com>
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
Changes in v2:
- Fixes: now names d8da2da21fdb. 3d725965f836 still returned -EIO on a
  short read; d8da2da21fdb is the commit that dropped it (sashiko-bot).
  The commit message says so in a new paragraph.
- Shortened the comment as Tom suggested, saying INIT_EX rather than
  SNP_INIT_EX, since this buffer is passed to SEV_CMD_INIT_EX.
- Kept Tom's Tested-by: the code is unchanged apart from that comment.
- Cc Jacky Li, author of d8da2da21fdb.

v1: https://lore.kernel.org/all/20261126092001.2099312-1-gokul02k@gmail.com/

Tom Lendacky tested v1.  I built v2 at W=1 with CONFIG_CRYPTO_DEV_SP_PSP=y,
and confirmed sev-dev.o is not built with it =n.

What this does not cover, and I would rather say so up front than have it
found in review: the failure in the report starts with an interrupted
kernel_write() in sev_write_init_ex_file().  That file is opened without
O_TRUNC, so a partial overwrite leaves a full-length file whose head is new
and whose tail is stale.  Such a file passes the length check this patch
adds and still reaches the firmware.  Making the write side leave either
nothing or something detectably invalid behind is a separate change, and I
did not want to bundle an untested design decision with this one.

I also have no explanation yet for the widespread memory corruption in the
report.  A zeroed or stale NV buffer should not produce corrupted page
tables, so I assume something else is going on there and this patch does
not claim to address it.

I am happy to follow up on the write side.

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


